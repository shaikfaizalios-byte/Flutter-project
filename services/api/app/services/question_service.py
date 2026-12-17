"""Question bank queries and reviewer edits."""

import uuid
from collections import Counter
from collections.abc import Sequence
from dataclasses import asdict, dataclass
from datetime import UTC, datetime
from typing import Any, Literal, cast

from sqlalchemy import Select, and_, exists, func, or_, select
from sqlalchemy.orm import Session, selectinload, undefer
from sqlalchemy.sql.base import ExecutableOption

from app.domain import ai_reading, question_history, typed_answers
from app.domain.answer_key import KeyQuestion, plan_key
from app.domain.answer_keys import answer_changed, key_problems
from app.domain.errors import ConflictError, DomainError, InvalidReferenceError, NotFoundError
from app.domain.figures import figure_box_problem, page_box
from app.domain.import_checks import CheckedQuestion, check_import
from app.domain.library import DRAFT
from app.domain.official_key import KeyTarget, plan_official_key, read_official_key
from app.domain.question_formats import (
    FORMATS,
    SINGLE_ANSWER,
    SPEC_FORMATS,
    answer_type_of,
    spec_problems,
)
from app.domain.segmentation import AnswerKeyRead, Issue, IssueCode, content_issues
from app.integrations.storage import DocumentStorage
from app.models.ai import AIExplanation, DraftStatus
from app.models.document import Document
from app.models.library import LibraryEntry
from app.models.question import (
    ExamFormat,
    Passage,
    Question,
    QuestionFigure,
    QuestionIssue,
    QuestionOption,
    QuestionOrigin,
    QuestionPattern,
    Topic,
    TopicStatus,
    VerificationStatus,
)
from app.schemas.document import AnswerKeyResult
from app.schemas.question import (
    AIExplanationRead,
    AIProvenance,
    AnswerKeyUpdate,
    BulkAssign,
    BulkAssignResult,
    ExamFormatRead,
    FigureCreate,
    FigureRead,
    ImportCheckRead,
    IssueRead,
    KeySaved,
    OfficialKeyResult,
    OptionRead,
    PaperAnswerRead,
    PaperDateRead,
    ParseSummary,
    PassageRead,
    PatternRead,
    QuestionList,
    QuestionRead,
    QuestionRevisionRead,
    QuestionUpdate,
    SectionCountRead,
    TopicRead,
)
from app.services.exam_formats import published_formats
from app.services.exam_profiles import profile_for
from app.services.media import figure_reads
from app.services.page_layout import PdfRenderer
from app.services.patterns import (
    clear_pattern,
    pattern_candidates,
    refresh_pattern,
    visible_pattern,
)
from app.services.practice_service import apply_final_key
from app.services.question_history import (
    current_snapshot,
    extracted_snapshots,
    record_edit,
)
from app.services.question_history import revisions as question_revisions
from app.services.shared_bank import visible_question
from app.services.topic_service import topic_scope

# Issues recomputed from the question's current content after every edit.
CONTENT_ISSUE_CODES = {
    IssueCode.MISSING_ANSWER,
    IssueCode.INCOMPLETE_OPTIONS,
    IssueCode.EMPTY_OPTION,
    IssueCode.ANSWER_NOT_IN_OPTIONS,
}


# Issues a reviewer resolves by verifying one question after looking at it; "verify clean"
# (bulk) never verifies a question that has them open.
REVIEW_FIRST_CODES = {
    ai_reading.AI_TEXT_MISMATCH,
    ai_reading.AI_READ_UNCHECKED,
    IssueCode.UNREADABLE_TEXT,
    IssueCode.POSSIBLY_MULTIPLE_CORRECT,
}

# A learner reported the question as wrong or unclear (resolved when it is re-verified).
LEARNER_REPORT = "learner_report"


class CannotVerifyError(DomainError):
    status_code = 422
    code = "cannot_verify"


@dataclass(frozen=True, slots=True)
class QuestionFilter:
    query: str | None = None
    exam_code: str | None = None
    section: str | None = None
    subject: str | None = None
    topic_id: uuid.UUID | None = None
    pattern_id: uuid.UUID | None = None
    language: str | None = None
    document_id: uuid.UUID | None = None
    status: str | None = None
    has_issues: bool | None = None
    image_dependent: bool | None = None
    origin: str | None = None


def _clean(question: Question) -> bool:
    """Nothing for a reviewer to fix: see QuestionService.verify_clean."""
    if any(not i.resolved and i.code in CONTENT_ISSUE_CODES for i in question.issues):
        return False
    if question.image_dependent and not question.figures:
        return False
    if any(not i.resolved and i.code in REVIEW_FIRST_CODES for i in question.issues):
        return False  # read by AI and not confirmed by the page text: a person must look
    if question.format in SPEC_FORMATS:
        return not spec_problems(question.format, question.answer_spec, len(question.options))
    if question.answer_type == "typed":
        return bool(question.typed_answer)
    if question.answer_type == "written":
        return bool(question.model_answer and question.model_answer.strip())
    position = question.correct_option_position
    return position is not None and len(question.options) >= 2 and position <= len(question.options)


_STOP_WORDS = frozenset(
    {"a", "an", "and", "the", "in", "of", "on", "to", "for", "with", "is", "or"}
)


def _text_conditions(query: str) -> list[Any]:
    """Every word of the search appears in the question: its stem, an option, its passage, or
    its topic / question-type name ("swift closures" finds a closures question in Swift)."""
    words = [w for w in query.casefold().split() if w not in _STOP_WORDS] or query.split()
    conditions: list[Any] = []
    for word in words[:8]:
        # A simple plural: "closures" also finds "closure" (the singular is inside both).
        if len(word) > 4 and word.endswith("s") and not word.endswith("ss"):
            word = word[:-1]
        like = f"%{_escape_like(word)}%"
        conditions.append(
            or_(
                Question.stem.ilike(like, escape="\\"),
                Question.transcript.ilike(like, escape="\\"),
                select(QuestionOption.position)
                .where(
                    QuestionOption.question_id == Question.id,
                    QuestionOption.text.ilike(like, escape="\\"),
                )
                .exists(),
                select(Passage.id)
                .where(Passage.id == Question.passage_id, Passage.text.ilike(like, escape="\\"))
                .exists(),
                select(Topic.id)
                .where(Topic.id == Question.topic_id, Topic.name.ilike(like, escape="\\"))
                .exists(),
                select(QuestionPattern.id)
                .where(
                    QuestionPattern.id == Question.pattern_id,
                    QuestionPattern.name.ilike(like, escape="\\"),
                )
                .exists(),
            )
        )
    return conditions


def _escape_like(value: str) -> str:
    return value.replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_")


_OPEN_ISSUE = exists().where(
    and_(QuestionIssue.question_id == Question.id, QuestionIssue.resolved.is_(False))
)


def _key_of(question: Question) -> tuple[object, ...]:
    """What a key decides, to tell whether the final one changed it."""
    return (
        question.correct_option_position,
        question.typed_answer,
        question.answer_spec,
        question.key_outcome,
        question.accepted_positions,
    )


class QuestionService:
    def __init__(self, session: Session, owner_id: uuid.UUID) -> None:
        self._session = session
        self._owner_id = owner_id

    # --- reads ------------------------------------------------------------------------

    def search(self, filters: QuestionFilter, *, limit: int, offset: int) -> QuestionList:
        stmt = self._apply(select(Question), filters)
        if filters.has_issues:
            critical = exists().where(
                QuestionIssue.question_id == Question.id,
                QuestionIssue.resolved.is_(False),
                QuestionIssue.code.in_(REVIEW_FIRST_CODES),
            )
            stmt = stmt.order_by(critical.desc())
        total = self._session.scalar(self._apply(select(func.count(Question.id)), filters)) or 0
        rows = self._session.scalars(
            stmt.options(*self._load_options())
            .order_by(
                Question.document_id, Question.section, Question.source_question_number, Question.id
            )
            .limit(limit)
            .offset(offset)
        ).all()
        return QuestionList(items=self._reads(rows), total=total, limit=limit, offset=offset)

    def by_ids(self, ids: list[uuid.UUID]) -> QuestionList:
        """Questions in the given order (missing ids are skipped)."""
        if not ids:
            return QuestionList(items=[], total=0, limit=len(ids), offset=0)
        rows = self._session.scalars(
            select(Question)
            .where(Question.id.in_(ids), visible_question(self._owner_id))
            .options(*self._load_options())
        ).all()
        by_id = {q.id: q for q in rows}
        ordered = [by_id[i] for i in ids if i in by_id]
        return QuestionList(
            items=self._reads(ordered),
            total=len(ordered),
            limit=len(ids),
            offset=0,
        )

    def get(self, question_id: uuid.UUID) -> QuestionRead:
        question = self._session.scalars(
            select(Question)
            .where(Question.id == question_id, visible_question(self._owner_id))
            .options(*self._load_options())
        ).first()
        if question is None:
            raise NotFoundError("Question not found.")
        return self._reads([question])[0]

    def topics(self, subject: str | None, exam_code: str | None = None) -> list[TopicRead]:
        """Shared topics plus the learner's own (for one exam, when given)."""
        stmt = (
            select(Topic)
            .where(*topic_scope(self._owner_id, exam_code))
            .order_by(Topic.subject, Topic.name)
        )
        if subject:
            stmt = stmt.where(Topic.subject == subject)
        return [TopicRead.model_validate(t) for t in self._session.scalars(stmt).all()]

    def patterns(self, topic_id: uuid.UUID | None) -> list[PatternRead]:
        stmt = (
            select(QuestionPattern)
            .join(Topic, Topic.id == QuestionPattern.topic_id)
            .where(*topic_scope(self._owner_id, None), visible_pattern(self._owner_id))
            .order_by(QuestionPattern.topic_id, QuestionPattern.sort_order, QuestionPattern.name)
        )
        if topic_id:
            stmt = stmt.where(QuestionPattern.topic_id == topic_id)
        return [
            PatternRead(id=p.id, topic_id=p.topic_id, name=p.name, own=p.owner_id is not None)
            for p in self._session.scalars(stmt).all()
        ]

    def exam_formats(self, exam_code: str | None) -> list[ExamFormatRead]:
        """Published formats (verified and retired, with their status); never drafts."""
        return [
            ExamFormatRead.model_validate(f) for f in published_formats(self._session, exam_code)
        ]

    def parse_summary(self, document_id: uuid.UUID) -> ParseSummary:
        document = self._session.get(Document, document_id)
        if document is None or document.owner_id != self._owner_id:
            raise NotFoundError("Document not found.")
        questions = self._session.scalars(
            select(Question)
            .where(Question.document_id == document_id)
            .options(selectinload(Question.issues), selectinload(Question.figures))
        ).all()
        sections: list[str] = []
        for q in sorted(questions, key=lambda q: q.source_question_number or 0):
            if q.section and q.section not in sections:
                sections.append(q.section)
        doc_issues = self._session.scalars(
            select(QuestionIssue).where(
                QuestionIssue.document_id == document_id, QuestionIssue.question_id.is_(None)
            )
        ).all()
        exam_format = (
            self._session.get(ExamFormat, document.exam_format_id)
            if document.exam_format_id
            else None
        )
        return ParseSummary(
            document_id=document_id,
            page_count=document.page_count,
            ai_read_status=document.ai_read_status,
            ai_read_pages_done=document.ai_read_pages_done,
            ai_read_error=document.ai_read_error,
            ai_read_suggested=document.ai_read_suggested,
            read_by_ai=sum(q.extracted_by == "ai" for q in questions),
            segmentation_status=document.segmentation_status,
            questions_found=len(questions),
            verified=sum(q.verification_status == VerificationStatus.VERIFIED for q in questions),
            rejected=sum(q.verification_status == VerificationStatus.REJECTED for q in questions),
            with_open_issues=sum(any(not i.resolved for i in q.issues) for q in questions),
            missing_answers=sum(
                (q.answer_spec is None)
                if q.format in SPEC_FORMATS
                else (q.typed_answer is None)
                if q.answer_type == "typed"
                else (q.correct_option_position is None)
                for q in questions
            ),
            image_dependent=sum(q.image_dependent for q in questions),
            with_figures=sum(bool(q.figures) for q in questions),
            unreadable_text=sum(
                any(i.code == IssueCode.UNREADABLE_TEXT and not i.resolved for i in q.issues)
                for q in questions
            ),
            topics_suggested=sum(
                q.topic_status == TopicStatus.SUGGESTED
                and q.verification_status != VerificationStatus.REJECTED
                for q in questions
            ),
            topics_unassigned=sum(
                q.topic_status == TopicStatus.UNASSIGNED
                and q.verification_status != VerificationStatus.REJECTED
                for q in questions
            ),
            topics_ai_pending=sum(
                q.topic_status == TopicStatus.UNASSIGNED
                and q.topic_suggested_by is None
                and q.verification_status != VerificationStatus.REJECTED
                for q in questions
            ),
            patterns_suggested=sum(
                q.pattern_status == TopicStatus.SUGGESTED
                and q.pattern_id is not None
                and q.verification_status != VerificationStatus.REJECTED
                for q in questions
            ),
            patterns_ai_pending=sum(
                q.pattern_status == TopicStatus.UNASSIGNED
                and q.topic_id is not None
                and q.pattern_suggested_by is None
                and q.verification_status != VerificationStatus.REJECTED
                for q in questions
            ),
            sections=sections,
            paper_date=PaperDateRead(
                exam_year=document.exam_year,
                exam_date=document.exam_date,
                exam_shift=document.exam_shift,
                status=document.paper_date_status,
                reason=document.paper_date_reason
                if document.paper_date_status == "suggested"
                else None,
            ),
            exam_format=ExamFormatRead.model_validate(exam_format) if exam_format else None,
            document_issues=[IssueRead.model_validate(i) for i in doc_issues],
        )

    # --- reviewer edits ---------------------------------------------------------------

    def _refuse_if_curated(self, question: Question) -> None:
        """A library question past its draft changes only by a new version, so its history and
        the attempts at it stay right."""
        entry = self._session.get(LibraryEntry, question.id)
        if entry is not None and entry.status != DRAFT:
            raise ConflictError(
                "library_question", "This is in the library: correct it there as a new version."
            )

    def update(self, question_id: uuid.UUID, data: QuestionUpdate) -> QuestionRead:
        question = self._get_or_404(question_id)
        self._refuse_if_curated(question)
        before = current_snapshot(question)
        changes = data.model_dump(exclude_unset=True)
        status = changes.pop("verification_status", None)

        if "options" in changes:
            question.options = [
                QuestionOption(position=i + 1, label=o["label"], text=o["text"])
                for i, o in enumerate(changes.pop("options"))
            ]
        self._change_format(question, changes)
        if "answer_type" in changes:
            answer_type = changes.pop("answer_type")
            if answer_type is not None and answer_type != question.answer_type:
                question.answer_type = answer_type
                # Switching type drops the other kind of answer (a typed question has no
                # option answer, and vice versa).
                question.correct_option_position = None
                question.typed_answer = None
                question.model_answer = None
                question.answer_source = None
                if answer_type == "written":
                    question.options = []  # written questions have no options
        if "typed_answer" in changes:
            typed = changes.pop("typed_answer")
            if question.answer_type != "typed" and typed is not None:
                raise InvalidReferenceError("Only typed-in questions have a typed answer.")
            if typed != question.typed_answer:
                question.typed_answer = typed_answers.clean(typed) if typed else None
                question.answer_source = "manual" if typed else None
        if "model_answer" in changes:
            written = changes.pop("model_answer")
            if question.answer_type != "written" and written is not None:
                raise InvalidReferenceError("Only written questions have a written answer.")
            question.model_answer = written
            question.answer_source = "manual" if written else None
        if "correct_option_position" in changes:
            position = changes.pop("correct_option_position")
            if position is not None and question.answer_type == "typed":
                raise InvalidReferenceError("A typed-in question has no option answer.")
            if position != question.correct_option_position:
                question.correct_option_position = position
                question.answer_source = "manual" if position is not None else None
        if "topic_id" in changes:
            topic_id = changes.pop("topic_id")
            topic = (
                self._session.scalar(
                    select(Topic).where(
                        Topic.id == topic_id, *topic_scope(self._owner_id, question.exam_code)
                    )
                )
                if topic_id is not None
                else None
            )
            if topic_id is not None and topic is None:
                raise InvalidReferenceError("Unknown topic for this question's exam.")
            question.topic_id = topic_id
            question.topic_status = TopicStatus.CONFIRMED if topic_id else TopicStatus.UNASSIGNED
            question.topic_suggested_by = None
            question.topic_suggestion_reason = None
            if topic is not None and "subject" not in changes:
                question.subject = topic.subject
        pattern_change = "pattern_id" in changes
        pattern_id = changes.pop("pattern_id", None)
        for field_name, value in changes.items():
            setattr(question, field_name, value)
        if pattern_change:
            self._set_pattern(question, pattern_id)
        elif data.model_fields_set & {"topic_id", "stem"}:
            refresh_pattern(question, pattern_candidates(self._session, self._owner_id))

        content_changed = bool(data.model_fields_set - {"verification_status"})
        self._refresh_content_issues(question)
        record_edit(self._session, question, before)

        if status == VerificationStatus.VERIFIED:
            self._verify(question)
        elif status is not None:
            question.verification_status = status
            question.verified_at = None
        elif content_changed and question.verification_status == VerificationStatus.VERIFIED:
            # An edited question must be re-checked before it counts as verified again.
            question.verification_status = VerificationStatus.UNVERIFIED
            question.verified_at = None

        self._session.commit()
        self._session.expire(question)  # reload relationships changed via their ids
        return self.get(question_id)

    def revisions(self, question_id: uuid.UUID) -> list[QuestionRevisionRead]:
        """The question's history, oldest first (own questions only)."""
        question = self._get_or_404(question_id)
        return [
            QuestionRevisionRead.model_validate(r)
            for r in question_revisions(self._session, question.id)
        ]

    def report(self, question_id: uuid.UUID, reason: str, note: str) -> QuestionRead:
        """A learner flags a question. It gets an open "learner_report" issue and, if it was
        verified, goes back to review (out of practice until re-approved)."""
        question = self._get_or_404(question_id)
        detail = f"{reason}: {note}" if note else reason
        question.issues.append(
            QuestionIssue(
                document_id=question.document_id, code=LEARNER_REPORT, detail=detail[:500]
            )
        )
        if question.verification_status == VerificationStatus.VERIFIED:
            question.verification_status = VerificationStatus.UNVERIFIED
            question.verified_at = None
        self._session.commit()
        return self.get(question_id)

    def apply_answer_key(
        self, document_id: uuid.UUID, read: AnswerKeyRead, read_by: str
    ) -> AnswerKeyResult:
        """Fills in missing answers of one paper; see app/domain/answer_key.py."""
        document = self._session.get(Document, document_id)
        if document is None or document.owner_id != self._owner_id:
            raise NotFoundError("Document not found.")
        questions = self._session.scalars(
            select(Question)
            .where(
                Question.document_id == document_id,
                Question.origin == QuestionOrigin.SOURCE,
                Question.format.in_(SINGLE_ANSWER),
                Question.verification_status != VerificationStatus.REJECTED,
            )
            .options(*self._load_options())
        ).all()
        plan = plan_key(
            [
                KeyQuestion(
                    q.id,
                    q.source_question_number or 0,
                    q.correct_option_position,
                    len(q.options),
                    q.section,
                )
                for q in questions
            ],
            read.entries,
            read.scoped,
        )
        for question in questions:
            if question.id in plan.apply:
                before = current_snapshot(question)
                question.correct_option_position = plan.apply[question.id]
                question.answer_source = "answer_key"
                self._refresh_content_issues(question)
                record_edit(self._session, question, before)
            elif question.id in plan.conflicts:
                question.issues.append(
                    QuestionIssue(
                        document_id=document_id,
                        code=IssueCode.CONFLICTING_ANSWERS,
                        detail=plan.conflicts[question.id][:500],
                    )
                )
        self._session.commit()
        return AnswerKeyResult(
            read_by=read_by,
            applied=len(plan.apply),
            agreed=plan.agreed,
            conflicts=len(plan.conflicts),
            unmatched=plan.unmatched,
            ambiguous=plan.ambiguous,
            without_answer=sum(q.correct_option_position is None for q in questions),
            problems=read.problems,
        )

    def set_answer_key(self, question_id: uuid.UUID, data: AnswerKeyUpdate) -> KeySaved:
        """Records the official key. A final key re-marks every attempt at this question."""
        question = self._get_or_404(question_id)
        self._refuse_if_curated(question)
        before = current_snapshot(question)
        problems = key_problems(
            format_name=question.format,
            outcome=data.outcome,
            accepted=data.accepted_positions,
            option_count=len(question.options),
        )
        if data.answer_spec is not None:
            problems += spec_problems(question.format, data.answer_spec, len(question.options))
        if problems:
            raise InvalidReferenceError("; ".join(problems))
        was_provisional = question.key_stage == "provisional"
        earlier = _key_of(question)
        if data.correct_option_position is not None:
            question.correct_option_position = data.correct_option_position
        if data.typed_answer is not None:
            question.typed_answer = data.typed_answer
        if data.answer_spec is not None:
            question.answer_spec = data.answer_spec
        if data.outcome == "several" and data.accepted_positions:
            question.correct_option_position = data.accepted_positions[0]
        question.key_stage = data.stage
        question.key_outcome = data.outcome
        question.accepted_positions = data.accepted_positions
        if was_provisional and answer_changed(earlier, _key_of(question), data.stage):
            question.key_changed = True
        question.answer_source = "answer_key"
        record_edit(self._session, question, before)
        self._session.flush()
        remarked = apply_final_key(self._session, question) if data.stage == "final" else 0
        self._session.commit()
        return KeySaved(question=self.get(question_id), sessions_remarked=remarked)

    def apply_official_key(self, document_id: uuid.UUID, pages: list[str]) -> OfficialKeyResult:
        """Matches a key file to a paper by official ID. Unlike a plain key it may overwrite: a
        final key replaces the provisional one and re-marks attempts."""
        document = self._session.get(Document, document_id)
        if document is None or document.owner_id != self._owner_id:
            raise NotFoundError("Document not found.")
        key = read_official_key(pages)
        if not key.entries:
            raise InvalidReferenceError("No question IDs were found in this file.")
        if key.stage is None:
            raise InvalidReferenceError("This file doesn't say whether it is provisional or final.")
        questions = self._session.scalars(
            select(Question)
            .where(Question.document_id == document_id, Question.external_id.is_not(None))
            .options(*self._load_options())
        ).all()
        if not questions:
            raise InvalidReferenceError("This paper has no official question IDs.")
        plan = plan_official_key(
            [
                KeyTarget(
                    q.external_id or "",
                    q.source_question_number or 0,
                    q.answer_type == "typed",
                    {o.external_id: o.position for o in q.options if o.external_id},
                )
                for q in questions
            ],
            key,
        )
        by_id = {q.external_id: q for q in questions}
        remarked = 0
        for decision in plan.decisions:
            saved = self.set_answer_key(
                by_id[decision.external_id].id,
                AnswerKeyUpdate(
                    stage=cast("Literal['provisional', 'final']", key.stage),
                    outcome=cast("Literal['one', 'several', 'dropped']", decision.outcome),
                    accepted_positions=list(decision.accepted) if decision.accepted else None,
                    correct_option_position=decision.position,
                    answer_spec=dict(decision.spec) if decision.spec else None,
                ),
            )
            remarked += saved.sessions_remarked
        outcomes = Counter(d.outcome for d in plan.decisions)
        return OfficialKeyResult(
            stage=key.stage,
            applied=len(plan.decisions),
            several=outcomes["several"],
            dropped=outcomes["dropped"],
            missing=plan.missing,
            problems=plan.problems,
            sessions_remarked=remarked,
        )

    def import_check(self, document_id: uuid.UUID, format_code: str) -> ImportCheckRead:
        """Looks at an imported paper against a format. Changes nothing."""
        document = self._session.get(Document, document_id)
        if document is None or document.owner_id != self._owner_id:
            raise NotFoundError("Document not found.")
        exam_format = self._session.scalar(
            select(ExamFormat).where(
                ExamFormat.code == format_code, ExamFormat.exam_code == document.exam_code
            )
        )
        if exam_format is None:
            raise InvalidReferenceError("That format isn't one of this exam's.")
        questions = self._session.scalars(
            select(Question).where(
                Question.document_id == document_id,
                Question.verification_status != VerificationStatus.REJECTED,
                Question.translation_of_id.is_(None),
            )
        ).all()
        check = check_import(
            exam_format.sections or [],
            [
                CheckedQuestion(
                    q.source_question_number or 0,
                    q.section,
                    q.format,
                    q.key_outcome == "dropped"
                    or q.correct_option_position is not None
                    or q.answer_spec is not None
                    or q.typed_answer is not None,
                )
                for q in questions
            ],
        )
        return ImportCheckRead(
            ok=check.ok,
            sections=[SectionCountRead(**asdict(s)) for s in check.sections],
            problems=list(check.problems),
        )

    def bulk_assign(self, data: BulkAssign) -> BulkAssignResult:
        """Sets a topic, a model or a review state on many questions, each checked as if edited
        alone. One that can't take it is reported, and the rest go on."""
        changes = data.model_dump(exclude_unset=True, exclude={"question_ids"})
        updated, failed = 0, []
        for question_id in data.question_ids:
            try:
                self.update(question_id, QuestionUpdate.model_validate(changes))
                updated += 1
            except DomainError:
                self._session.rollback()
                failed.append(question_id)
        return BulkAssignResult(updated=updated, failed=failed)

    def set_translation(self, question_id: uuid.UUID, of: uuid.UUID | None) -> QuestionRead:
        """This question is ``of`` in another language, and counts once. Null unlinks it."""
        question = self._get_or_404(question_id)
        if of is not None:
            target = self._get_or_404(of)
            if (
                target.id == question.id
                or target.language == question.language
                or target.exam_code != question.exam_code
                or target.translation_of_id is not None
            ):
                raise InvalidReferenceError("That can't be a translation of this question.")
        question.translation_of_id = of
        self._session.commit()
        return self.get(question_id)

    def set_passage_kind(self, passage_id: uuid.UUID, kind: str) -> PassageRead:
        passage = self._session.get(Passage, passage_id)
        owner = (
            self._session.scalar(
                select(Document.owner_id).where(Document.id == passage.document_id)
            )
            if passage is not None
            else None
        )
        if passage is None or owner != self._owner_id:
            raise NotFoundError("Passage not found.")
        passage.kind = kind
        self._session.commit()
        return PassageRead.model_validate(passage)

    def _verify(self, question: Question) -> None:
        blocking = [
            i.code for i in question.issues if not i.resolved and i.code in CONTENT_ISSUE_CODES
        ]
        if blocking:
            raise CannotVerifyError(
                "Fix these before verifying: " + ", ".join(sorted(set(blocking))) + "."
            )
        question.verification_status = VerificationStatus.VERIFIED
        question.verified_at = datetime.now(UTC)
        if question.topic_status == TopicStatus.SUGGESTED:
            question.topic_status = TopicStatus.CONFIRMED  # the reviewer saw and kept it
        if question.pattern_status == TopicStatus.SUGGESTED and question.pattern_id is not None:
            question.pattern_status = TopicStatus.CONFIRMED
            question.pattern_suggestion_reason = None
        for issue in question.issues:
            issue.resolved = True

    def _set_pattern(self, question: Question, pattern_id: uuid.UUID | None) -> None:
        """A reviewer's choice: a pattern of the question's topic, or none."""
        if pattern_id is None:
            clear_pattern(question)
            return
        pattern = self._session.get(QuestionPattern, pattern_id)
        if (
            pattern is None
            or pattern.topic_id != question.topic_id
            or pattern.owner_id not in (None, self._owner_id)
        ):
            raise InvalidReferenceError("Unknown pattern for this question's topic.")
        question.pattern_id = pattern.id
        question.pattern_status = TopicStatus.CONFIRMED
        question.pattern_suggestion_reason = None
        if question.topic_status == TopicStatus.SUGGESTED:
            question.topic_status = TopicStatus.CONFIRMED  # choosing a pattern keeps the topic
            question.topic_suggested_by = None
            question.topic_suggestion_reason = None

    @staticmethod
    def _change_format(question: Question, changes: dict[str, Any]) -> None:
        """A reviewer sets the format and, for formats that need it, its answer."""
        name = changes.pop("format", None) or question.format
        if name not in FORMATS:
            raise InvalidReferenceError("Unknown question format.")
        spec_given = "answer_spec" in changes
        spec = changes.pop("answer_spec", None) if spec_given else question.answer_spec
        if name == question.format and not spec_given:
            return
        if name not in SPEC_FORMATS:
            spec = None
        options = changes.get("options", question.options)
        problems = spec_problems(name, spec, len(options)) if name in SPEC_FORMATS else []
        if problems and spec is not None:
            raise InvalidReferenceError(problems[0])
        target = answer_type_of(name)
        if target != question.answer_type:
            question.format = "single_correct"  # lets answer_type follow, then is set below
            changes["answer_type"] = target
        question.format = name
        question.answer_spec = spec
        question.answer_source = "manual" if spec is not None else question.answer_source

    def _refresh_content_issues(self, question: Question) -> None:
        question.issues = [i for i in question.issues if i.code not in CONTENT_ISSUE_CODES]
        if question.format in SPEC_FORMATS:
            if question.answer_spec is None:
                question.issues.append(
                    QuestionIssue(document_id=question.document_id, code=IssueCode.MISSING_ANSWER)
                )
            return
        found = content_issues(
            option_texts=[o.text for o in question.options],
            answer_position=question.correct_option_position,
            expected_options=(
                profile_for(self._session, question.exam_code).parser_options
                if question.exam_code
                else None
            ),
            option_figures={f.option_position for f in question.figures if f.option_position},
            answer_type=question.answer_type,
            typed_answer=question.typed_answer,
            model_answer=question.model_answer,
        )
        position = question.correct_option_position
        if position is not None and position > len(question.options):
            found.append(Issue(IssueCode.ANSWER_NOT_IN_OPTIONS, f"answer {position}"))
        for issue in found:
            question.issues.append(
                QuestionIssue(
                    document_id=question.document_id, code=issue.code, detail=issue.detail
                )
            )

    def figure(self, question_id: uuid.UUID, figure_id: uuid.UUID) -> QuestionFigure:
        """A figure with its image bytes; 404 unless the caller may see the question."""
        figure = self._session.scalars(
            select(QuestionFigure)
            .join(Question, Question.id == QuestionFigure.question_id)
            .where(
                QuestionFigure.id == figure_id,
                QuestionFigure.question_id == question_id,
                visible_question(self._owner_id),
            )
            .options(undefer(QuestionFigure.data))
        ).first()
        if figure is None:
            raise NotFoundError("Figure not found.")
        return figure

    def add_figure(
        self, question_id: uuid.UUID, data: FigureCreate, storage: DocumentStorage
    ) -> FigureRead:
        """Crops a region a reviewer marked on one of the paper's pages and keeps it as a
        figure of the question (rendered from the original PDF, so it is shown as printed)."""
        question = self._get_or_404(question_id)
        document = (
            self._session.get(Document, question.document_id) if question.document_id else None
        )
        if document is None:
            raise InvalidReferenceError("Only questions read from a paper have its pages.")
        if not 1 <= data.page_number <= document.page_count:
            raise InvalidReferenceError("That page is not in the paper.")
        problem = figure_box_problem(data.box)
        if problem:
            raise InvalidReferenceError(problem)
        if (data.kind == "option") != (data.option_position is not None):
            raise InvalidReferenceError("An option figure needs its option, and only it.")
        path = storage.path_for(document.storage_key)
        if not path.exists():
            raise NotFoundError("The original file is no longer available.")
        with PdfRenderer(path) as renderer:
            width, height = renderer.page_size(data.page_number)
            box = page_box(data.box, width, height)
            png, pixels_w, pixels_h = renderer.render(data.page_number, box)
        order = max((f.sort_order for f in question.figures), default=0) + 1
        figure = QuestionFigure(
            question_id=question.id,
            kind=data.kind,
            option_position=data.option_position,
            sort_order=order,
            page_number=data.page_number,
            box=[box.left, box.bottom, box.right, box.top],
            width=pixels_w,
            height=pixels_h,
            data=png,
            source="reviewer",
        )
        self._session.add(figure)
        question.image_dependent = True
        self._session.commit()
        return FigureRead.model_validate(figure)

    def delete_figure(self, question_id: uuid.UUID, figure_id: uuid.UUID) -> None:
        """Removes a figure from one's own question (e.g. matched to the wrong question)."""
        question = self._get_or_404(question_id)
        figure = next((f for f in question.figures if f.id == figure_id), None)
        if figure is None:
            raise NotFoundError("Figure not found.")
        self._session.delete(figure)
        self._session.commit()

    def accept_suggested_topics(self, document_id: uuid.UUID) -> tuple[int, int]:
        """Confirm every suggested topic, and every suggested pattern, of a paper's
        (non-rejected) questions. Returns (topics accepted, patterns accepted)."""
        document = self._session.get(Document, document_id)
        if document is None or document.owner_id != self._owner_id:
            raise NotFoundError("Document not found.")
        questions = self._session.scalars(
            select(Question)
            .where(
                Question.document_id == document_id,
                Question.owner_id == self._owner_id,
                Question.verification_status != VerificationStatus.REJECTED,
            )
            .options(selectinload(Question.topic))
        ).all()
        topics = patterns = 0
        for question in questions:
            if question.topic_status == TopicStatus.SUGGESTED and question.topic_id is not None:
                question.topic_status = TopicStatus.CONFIRMED
                question.topic_suggested_by = None
                question.topic_suggestion_reason = None
                if question.subject is None and question.topic is not None:
                    question.subject = question.topic.subject
                topics += 1
            if (
                question.pattern_status == TopicStatus.SUGGESTED
                and question.pattern_id is not None
                and question.topic_status == TopicStatus.CONFIRMED
            ):
                question.pattern_status = TopicStatus.CONFIRMED
                question.pattern_suggestion_reason = None
                patterns += 1
        self._session.commit()
        return topics, patterns

    def verify_clean(self, document_id: uuid.UUID) -> tuple[int, int]:
        """Verify every unverified question of a paper that needs nothing from a reviewer:
        answer known, at least two options (or a typed answer), no open content issue, and
        not image-dependent unless a figure was cropped. Returns (verified, left for review).
        """
        document = self._session.get(Document, document_id)
        if document is None or document.owner_id != self._owner_id:
            raise NotFoundError("Document not found.")
        questions = self._session.scalars(
            select(Question)
            .where(
                Question.document_id == document_id,
                Question.owner_id == self._owner_id,
                Question.origin == QuestionOrigin.SOURCE,
                Question.verification_status == VerificationStatus.UNVERIFIED,
            )
            .options(*self._load_options())
        ).all()
        verified = 0
        for question in questions:
            if not _clean(question):
                continue
            self._verify(question)
            verified += 1
        self._session.commit()
        return verified, len(questions) - verified

    # --- helpers ----------------------------------------------------------------------

    def _get_or_404(self, question_id: uuid.UUID) -> Question:
        question = self._session.scalars(
            select(Question)
            .where(Question.id == question_id, Question.owner_id == self._owner_id)
            .options(*self._load_options())
        ).first()
        if question is None:
            raise NotFoundError("Question not found.")
        return question

    @staticmethod
    def _load_options() -> list[ExecutableOption]:
        return [
            selectinload(Question.options),
            selectinload(Question.issues),
            selectinload(Question.passage),
            selectinload(Question.topic),
            selectinload(Question.pattern),
            selectinload(Question.figures),
        ]

    def _filenames(self, ids: set[uuid.UUID | None]) -> dict[uuid.UUID, str]:
        valid = {i for i in ids if i is not None}
        if not valid:
            return {}
        rows = self._session.execute(
            select(Document.id, Document.original_filename).where(Document.id.in_(valid))
        ).all()
        return {row[0]: row[1] for row in rows}

    def _shared_sources(self, ids: set[uuid.UUID | None]) -> dict[uuid.UUID, str]:
        valid = {i for i in ids if i is not None}
        if not valid:
            return {}
        rows = self._session.execute(
            select(Document.id, Document.shared_source).where(
                Document.id.in_(valid), Document.shared_at.is_not(None)
            )
        ).all()
        return {row[0]: row[1] or "" for row in rows}

    def _apply[*Ts](self, stmt: Select[*Ts], f: QuestionFilter) -> Select[*Ts]:
        stmt = stmt.where(Question.owner_id == self._owner_id)
        if f.exam_code:
            stmt = stmt.where(Question.exam_code == f.exam_code)
        if f.section:
            stmt = stmt.where(Question.section == f.section)
        if f.subject:
            stmt = stmt.where(Question.subject == f.subject)
        if f.topic_id:
            stmt = stmt.where(Question.topic_id == f.topic_id)
        if f.pattern_id:
            stmt = stmt.where(Question.pattern_id == f.pattern_id)
        if f.language:
            stmt = stmt.where(Question.language == f.language)
        if f.document_id:
            stmt = stmt.where(Question.document_id == f.document_id)
        if f.status:
            stmt = stmt.where(Question.verification_status == f.status)
        if f.origin:
            stmt = stmt.where(Question.origin == f.origin)
        if f.image_dependent is not None:
            stmt = stmt.where(Question.image_dependent.is_(f.image_dependent))
        if f.has_issues is not None:
            stmt = stmt.where(_OPEN_ISSUE if f.has_issues else ~_OPEN_ISSUE)
        if f.query:
            stmt = stmt.where(*_text_conditions(f.query))
        return stmt

    def _reads(self, questions: Sequence[Question]) -> list[QuestionRead]:
        filenames = self._filenames({q.document_id for q in questions if q.document_id})
        explanations: dict[uuid.UUID, AIExplanation] = {}
        ids = [q.id for q in questions]
        if ids:
            for row in self._session.scalars(
                select(AIExplanation)
                .where(
                    AIExplanation.question_id.in_(ids), AIExplanation.status != DraftStatus.REJECTED
                )
                .order_by(AIExplanation.created_at)
            ):
                explanations[row.question_id] = row  # latest wins
        sources = self._shared_sources(
            {q.document_id for q in questions if q.owner_id != self._owner_id}
        )
        library_sources = dict(
            self._session.execute(
                select(LibraryEntry.question_id, LibraryEntry.source_type).where(
                    LibraryEntry.question_id.in_([q.id for q in questions])
                )
            )
            .tuples()
            .all()
        )
        extracted = extracted_snapshots(
            self._session,
            [q.id for q in questions if q.answer_source not in ("answer_key", "inline", "ai")],
        )
        reads = []
        for q in questions:
            read = self._read(q, filenames, explanations.get(q.id))
            origin = question_history.answer_origin(
                origin=q.origin,
                answer_source=q.answer_source,
                answered=question_history.has_answer(current_snapshot(q)),
            )
            paper = (
                question_history.paper_answer(extracted.get(q.id)) if origin == "reviewer" else None
            )
            read = read.model_copy(
                update={
                    "library_source": library_sources.get(q.id),
                    "answer_origin": origin,
                    "paper_answer": PaperAnswerRead.model_validate(paper, from_attributes=True)
                    if paper
                    else None,
                }
            )
            if q.owner_id != self._owner_id:
                # Someone else's paper from the shared bank: read-only, and the publisher's
                # file name and review notes are replaced by the recorded source.
                read = read.model_copy(
                    update={
                        "read_only": True,
                        "shared_source": sources.get(q.document_id) if q.document_id else None,
                        "document_filename": None,
                        "issues": [],
                        "open_issue_count": 0,
                        "ai_explanation": None,
                        "figures": figure_reads(q.figures, public=True),
                    }
                )
            reads.append(read)
        return reads

    @staticmethod
    def _read(
        question: Question,
        filenames: dict[uuid.UUID, str],
        ai_explanation: AIExplanation | None = None,
    ) -> QuestionRead:
        return QuestionRead(
            id=question.id,
            origin=question.origin,
            exam_code=question.exam_code,
            section=question.section,
            subject=question.subject,
            topic=TopicRead.model_validate(question.topic) if question.topic else None,
            topic_status=question.topic_status,
            topic_suggested_by=question.topic_suggested_by
            if question.topic_status == TopicStatus.SUGGESTED
            else None,
            topic_suggestion_reason=question.topic_suggestion_reason
            if question.topic_status == TopicStatus.SUGGESTED
            else None,
            pattern=PatternRead.model_validate(question.pattern) if question.pattern else None,
            pattern_status=question.pattern_status if question.pattern else TopicStatus.UNASSIGNED,
            pattern_suggestion_reason=question.pattern_suggestion_reason
            if question.pattern and question.pattern_status == TopicStatus.SUGGESTED
            else None,
            stem=question.stem,
            language=question.language,
            document_id=question.document_id,
            document_filename=filenames.get(question.document_id) if question.document_id else None,
            source_question_number=question.source_question_number,
            source_pages=question.source_pages,
            passage=PassageRead.model_validate(question.passage) if question.passage else None,
            options=[OptionRead.model_validate(o) for o in question.options],
            correct_option_position=question.correct_option_position,
            answer_type=question.answer_type,
            format=question.format,
            answer_spec=question.answer_spec,
            key_stage=question.key_stage,
            key_outcome=question.key_outcome,
            accepted_positions=question.accepted_positions,
            key_changed=question.key_changed,
            translation_of_id=question.translation_of_id,
            marks=question.marks,
            word_limit=question.word_limit,
            sub_parts=question.sub_parts,
            choice_group=question.choice_group,
            typed_answer=question.typed_answer,
            model_answer=question.model_answer,
            typed_answer_numeric=bool(question.typed_answer)
            and typed_answers.is_numeric(question.typed_answer or ""),
            answer_source=question.answer_source,
            extracted_by=question.extracted_by,
            explanation=question.explanation,
            image_dependent=question.image_dependent,
            figures=[FigureRead.model_validate(f) for f in question.figures],
            verification_status=question.verification_status,
            verified_at=question.verified_at,
            issues=[IssueRead.model_validate(i) for i in question.issues],
            open_issue_count=sum(not i.resolved for i in question.issues),
            ai=AIProvenance(
                provider=question.ai_provider or "",
                model=question.ai_model or "",
                prompt_version=question.ai_prompt_version or "",
                source_question_id=question.ai_source_question_id,
                source_note=question.ai_source_note,
            )
            if question.origin == QuestionOrigin.AI
            else None,
            ai_explanation=AIExplanationRead.model_validate(ai_explanation)
            if ai_explanation
            else None,
            created_at=question.created_at,
            updated_at=question.updated_at,
        )
