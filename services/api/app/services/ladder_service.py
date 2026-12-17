"""Challenge Ladder: plans a round, writes and checks each question, marks the answers.

A round is planned without AI. The app then asks for its steps one at a time, so the loading
ladder fills in as each question passes its checks (and no single request runs for long). A
step's question passes only if it fits the schema, isn't a copy of a paper or web reference, is
unlike the session's other questions, and an independent solve reaches the same answer. A
question that keeps failing is replaced by a real reviewed question from the learner's papers.

Only the learner's own papers are used as examples or fallbacks: shared-bank papers are licensed
for practice, not for sending to an AI service. See app/domain/challenge_ladder.py.
"""

import logging
import random
import uuid
from collections import Counter
from collections.abc import Callable, Sequence
from datetime import UTC, datetime
from typing import Any, cast

from sqlalchemy import exists, func, select
from sqlalchemy.orm import Session, selectinload

from app.core.config import Settings
from app.domain import challenge_ladder as ladder
from app.domain import ladder_rules, question_formats
from app.domain.ai_content import PROMPT_VERSION
from app.domain.errors import (
    AIDisabledError,
    AIUnavailableError,
    ConflictError,
    InvalidReferenceError,
    NotFoundError,
    PlusRequiredError,
)
from app.domain.exam_format import SectionMarking
from app.domain.scoring import Answer
from app.domain.similarity import StemItem, similar_groups
from app.integrations.ai import AIProvider, AIProviderError, AIResult
from app.models.ai import AIGeneration
from app.models.document import Document
from app.models.exam import Exam
from app.models.ladder import GeneratedReview, LadderSession, LadderStep
from app.models.library import LibraryEntry
from app.models.question import (
    FigureKind,
    Question,
    QuestionFigure,
    QuestionIssue,
    QuestionOrigin,
    QuestionPattern,
    VerificationStatus,
)
from app.repositories.exam_repository import ExamRepository
from app.schemas.insights import RepeatsReport, TopicRepeat
from app.schemas.ladder import (
    LadderAnswer,
    LadderBest,
    LadderOverview,
    LadderPaper,
    LadderResult,
    LadderRoundRead,
    LadderStart,
    LadderStepRead,
    LadderTopic,
)
from app.services.chapter_map import unit_topics
from app.services.exam_profiles import profile_of
from app.services.insights_service import InsightsService
from app.services.ladder_benchmark import subject_open
from app.services.ladder_exam import exam_context
from app.services.ladder_verify import verify
from app.services.patterns import visible_pattern
from app.services.plus_service import PlusService
from app.services.question_service import REVIEW_FIRST_CODES
from app.services.shared_bank import library_question
from app.services.topic_service import visible_topics

logger = logging.getLogger(__name__)

SEARCH_TASK = "ladder_search"
QUESTION_TASK = "ladder_question"
SOLVE_TASK = "ladder_solve"
MAX_TOKENS = 4000


# Ladders whose examples are questions picked from the learner's papers.
PAPER_BASES = ("paper", "papers")


class LadderService:
    def __init__(
        self,
        session: Session,
        owner_id: uuid.UUID,
        provider: AIProvider | None,
        settings: Settings,
        *,
        rng: random.Random | None = None,
        now: Callable[[], datetime] | None = None,
    ) -> None:
        self._session = session
        self._owner_id = owner_id
        self._provider = provider
        self._settings = settings
        self._rng = rng or random.SystemRandom()
        self._now = now or (lambda: datetime.now(UTC))

    # --- overview ----------------------------------------------------------------------------

    def overview(self, exam_code: str) -> LadderOverview:
        exam = self._exam(exam_code)
        if profile_of(exam).kind == "descriptive":
            return LadderOverview(
                topics=[],
                best=None,
                available=False,
                free_per_day=self._settings.ladder_free_per_day,
                free_left_today=self.free_left_today(),
            )
        report = self._repeats(exam_code)
        papers = {t.topic_id: t.confirmed.papers for t in report.topics}
        order = {t.topic_id: index for index, t in enumerate(report.topics)}
        topics = sorted(
            visible_topics(self._session, self._owner_id, exam_code),
            key=lambda t: (order.get(t.id, len(order)), t.subject, t.name),
        )
        return LadderOverview(
            topics=[
                LadderTopic(
                    topic_id=t.id, name=t.name, subject=t.subject, papers=papers.get(t.id, 0)
                )
                for t in topics
            ],
            papers=self._paper_choices(exam_code),
            best=self._best(exam_code),
            free_per_day=self._settings.ladder_free_per_day,
            free_left_today=self.free_left_today(),
        )

    # --- Plus, or the free daily ladder -------------------------------------------------------

    def free_left_today(self) -> int | None:
        """Free ladders left today (UTC) for an account without Plus; None when it needs
        none (Plus is on, or the server doesn't ask for Plus)."""
        if not self._settings.plus_required_for_ai or self._plus().status().active:
            return None
        day = self._now().replace(hour=0, minute=0, second=0, microsecond=0)
        used = self._session.scalar(
            select(func.count(LadderSession.id)).where(
                LadderSession.owner_id == self._owner_id,
                LadderSession.free.is_(True),
                LadderSession.created_at >= day,
            )
        )
        return max(0, self._settings.ladder_free_per_day - (used or 0))

    def _plus(self) -> PlusService:
        return PlusService(self._session, self._owner_id, self._settings, now=self._now)

    def _starts_free(self) -> bool:
        """Whether a new ladder runs on the free allowance. Raises when the account has
        neither Plus (with AI requests left) nor a free ladder left today."""
        try:
            self._plus().check_ai_allowed()
        except PlusRequiredError:
            if not self.free_left_today():
                raise
            return True
        return False

    def _best(self, exam_code: str) -> LadderBest | None:
        """The highest first-round climb on this exam."""
        rows = self._session.execute(
            select(
                LadderStep.session_id, LadderStep.step, LadderStep.correct, LadderSession.topic_name
            )
            .join(LadderSession, LadderSession.id == LadderStep.session_id)
            .where(
                LadderSession.owner_id == self._owner_id,
                LadderSession.exam_code == exam_code,
                LadderStep.round_number == 1,
            )
        ).all()
        climbs: dict[uuid.UUID, list[tuple[int, bool | None]]] = {}
        names: dict[uuid.UUID, str] = {}
        for session_id, step, correct, topic_name in rows:
            climbs.setdefault(session_id, []).append((step, correct))
            names[session_id] = topic_name
        heights = [(ladder.climbed(steps), names[sid]) for sid, steps in climbs.items()]
        best = max(heights, key=lambda h: h[0], default=(0, ""))
        return LadderBest(step=best[0], topic_name=best[1]) if best[0] > 0 else None

    # --- rounds ------------------------------------------------------------------------------

    def start(self, request: LadderStart) -> LadderRoundRead:
        """Plans round 1. No AI call yet."""
        self._require_provider()
        free = self._starts_free()
        exam = self._exam(request.exam_code)
        if profile_of(exam).kind == "descriptive":
            raise ConflictError("ladder_mcq_only", "The ladder is for multiple-choice exams.")
        if request.topic_id is None:
            practice = self._other_basis(request, free)
            return self._begin(practice)
        topic = next(
            (
                t
                for t in visible_topics(self._session, self._owner_id, request.exam_code)
                if t.id == request.topic_id
            ),
            None,
        )
        if topic is None:
            raise InvalidReferenceError("Unknown topic for this exam.")
        seeds = len(self._topic_questions(request.exam_code, topic.id))
        practice = LadderSession(
            owner_id=self._owner_id,
            exam_code=request.exam_code,
            topic_id=topic.id,
            topic_name=topic.name,
            subject=topic.subject,
            language=request.language,
            new_formats=request.include_new_formats,
            free=free,
            source_mix=(
                "web_only" if seeds == 0 else "web_main" if seeds < ladder.MIN_SEEDS else "papers"
            ),
        )
        return self._begin(practice)

    def _begin(self, practice: LadderSession) -> LadderRoundRead:
        self._session.add(practice)
        self._session.flush()
        if not self._context(practice).formats:
            self._session.rollback()
            raise ConflictError(
                "ladder_no_format", "The ladder can't write this exam's question formats yet."
            )
        steps = self._plan(practice, 1, {})
        self._session.commit()
        return self._round(practice, 1, steps)

    def next_round(self, session_id: uuid.UUID) -> LadderRoundRead:
        """ "Test me more": a harder round, weighted to the question types got wrong so far."""
        self._require_provider()
        self._plus().check_ai_allowed()  # a free ladder is one round
        practice = self._load(session_id)
        steps = self._steps(session_id)
        last = max(s.round_number for s in steps)
        if any(s.round_number == last and s.correct is None for s in steps):
            raise ConflictError("round_unfinished", "Finish this round first.")
        misses = Counter(s.model_name for s in steps if s.correct is False and s.model_name)
        planned = self._plan(practice, last + 1, misses)
        self._session.commit()
        return self._round(practice, last + 1, planned)

    def read_round(self, session_id: uuid.UUID, round_number: int) -> LadderRoundRead:
        practice = self._load(session_id)
        steps = [s for s in self._steps(session_id) if s.round_number == round_number]
        if not steps:
            raise NotFoundError("Round not found.")
        return self._round(practice, round_number, steps)

    def _plan(
        self, practice: LadderSession, round_number: int, misses: dict[str, int] | Counter[str]
    ) -> list[LadderStep]:
        models = self._models(practice)
        plan = ladder.plan_round(models, round_number, misses)
        steps = [
            LadderStep(
                session_id=practice.id,
                round_number=round_number,
                step=number,
                difficulty=item.difficulty,
                pattern_id=_pattern_id(item.model),
                model_name=item.model.name if item.model else None,
                second_pattern_id=_pattern_id(item.second),
                second_model_name=item.second.name if item.second else None,
                basis_papers=item.model.papers if item.model else 0,
            )
            for number, item in enumerate(plan, start=1)
        ]
        self._session.add_all(steps)
        self._session.flush()
        return steps

    def _models(self, practice: LadderSession) -> list[ladder.PlanModel]:
        """The topic's question types with their repeat counts, in the report's order; types not
        seen in the learner's papers follow."""
        if practice.topic_id is None:
            return []
        report = self._repeats(practice.exam_code)
        repeat: TopicRepeat | None = next(
            (t for t in report.topics if t.topic_id == practice.topic_id), None
        )
        counted = [
            ladder.PlanModel(p.name, p.confirmed.papers, p.confirmed.questions, p.pattern_id)
            for p in (repeat.patterns if repeat else [])
        ]
        seen = {m.id for m in counted}
        rest = self._session.scalars(
            select(QuestionPattern)
            .where(QuestionPattern.topic_id == practice.topic_id, visible_pattern(self._owner_id))
            .order_by(QuestionPattern.sort_order, QuestionPattern.name)
        ).all()
        return counted + [ladder.PlanModel(p.name, 0, 0, p.id) for p in rest if p.id not in seen]

    def _repeats(self, exam_code: str) -> RepeatsReport:
        return InsightsService(self._session, self._owner_id).repeats(exam_code, "mine")

    # --- generating a step -------------------------------------------------------------------

    def generate(self, session_id: uuid.UUID, round_number: int, number: int) -> LadderStepRead:
        """Fills one step with a question that passed every check. Safe to repeat."""
        provider = self._require_provider()
        practice = self._load(session_id)
        steps = self._steps(session_id)
        step = next((s for s in steps if s.round_number == round_number and s.step == number), None)
        if step is None:
            raise NotFoundError("Step not found.")
        if step.source is not None:
            return _step_read(step)
        if not (practice.free and round_number == 1):
            self._plus().check_ai_allowed()

        topic_questions = self._basis_questions(practice)
        wanted = {step.pattern_id, step.second_pattern_id} - {None}
        same_model = [(q, d) for q, d in topic_questions if q.pattern_id in wanted]
        exam = self._context(practice)
        gated = exam.strict and ladder_rules.is_gated(step.difficulty)
        if gated and not subject_open(self._session, practice.exam_code, practice.subject):
            # Generated questions at this level aren't switched on for this subject.
            self._replace(practice, exam, step, steps, same_model, topic_questions)
            self._session.commit()
            return _step_read(step)
        seeds = (
            self._seeds(same_model or topic_questions)
            if practice.basis == "topic"
            else self._paper_seeds(topic_questions)
        )
        # A paper ladder's examples are the paper's own questions: no web search for them.
        web = (
            [] if practice.basis in PAPER_BASES else self._web_references(provider, practice, steps)
        )
        if not seeds and not web and not exam.strict:
            # Nothing to base a question on, and nothing real to fall back on either.
            raise AIUnavailableError("No references could be found for this topic.")
        others = [s.stem for s in steps if s.stem]
        sources = [q.stem for q, _ in topic_questions] + [r.snippet for r in web]
        _set_marks(step, exam.marking)
        written = None
        if seeds or web:
            written = self._written_question(
                provider, exam, practice, step, steps, seeds, web, others, sources
            )
        if written is not None:
            question, checks = written
            _set_marks(step, exam.marking_for(question.format))
            if exam.strict and ladder_rules.needs_human_review(step.difficulty):
                self._queue_for_review(practice, step, question)
            shown = ladder.shuffled(question, self._rng)
            step.source = "ai"
            step.stem = shown.stem
            step.options = list(shown.options)
            step.answer_index = shown.answer_index
            step.solution = list(shown.solution)
            step.shortcut = shown.shortcut
            step.time_target_seconds = shown.time_target_seconds
            step.format = shown.format
            step.answer_spec = dict(shown.answer_spec) if shown.answer_spec else None
            step.basis_papers = max(step.basis_papers, len({s.paper_id for s in seeds}))
            step.basis_web = bool(web)
            step.checks = checks
        else:
            self._replace(practice, exam, step, steps, same_model, topic_questions)
        self._session.commit()
        return _step_read(step)

    def _written_question(
        self,
        provider: AIProvider,
        exam: ladder.ExamContext,
        practice: LadderSession,
        step: LadderStep,
        all_steps: Sequence[LadderStep],
        seeds: Sequence[ladder.Seed],
        web: Sequence[ladder.WebReference],
        others: Sequence[str],
        sources: Sequence[str],
    ) -> tuple[ladder.GeneratedQuestion, dict[str, Any] | None] | None:
        """A question that passed the checks, with how it was checked, or None when the attempts
        ran out."""
        rounds = [x for x in all_steps if x.round_number == step.round_number]
        missed = Counter(x.model_name for x in all_steps if x.correct is False and x.model_name)
        prompt = ladder.generator_prompt(
            exam=exam,
            topic=practice.topic_name,
            round_number=step.round_number,
            plan=[_planned(x) for x in rounds],
            number=step.step,
            seeds=seeds,
            web=web,
            avoid=others,
            missed=[name for name, _ in missed.most_common()],
            language=practice.language,
        )
        regenerations = invalid = 0
        while regenerations <= ladder.MAX_REGENERATIONS and invalid <= ladder.MAX_INVALID_RETRIES:
            result = self._ask(
                provider,
                QUESTION_TASK,
                ladder.LADDER_SYSTEM,
                prompt,
                ladder.STRICT_SCHEMA if exam.strict else ladder.GENERATED_SCHEMA,
            )
            if result is None:
                return None  # the AI service failed: a real question takes the step
            difficulty = cast("ladder.Difficulty", step.difficulty)
            question = ladder.validate_generated(result.data, exam, difficulty)
            if question is None:
                invalid += 1
                self._log(provider, QUESTION_TASK, "invalid", result, "schema")
                continue
            if ladder.is_copy(question.stem, sources):
                regenerations += 1
                self._log(provider, QUESTION_TASK, "invalid", result, "copy")
                continue
            if ladder.too_alike(question.stem, others):
                regenerations += 1
                self._log(provider, QUESTION_TASK, "invalid", result, "alike")
                continue
            self._log(provider, QUESTION_TASK, "ok", result, "generated", created=1)
            if exam.strict:
                verdict = verify(
                    question,
                    step.difficulty,
                    lambda task, system, text, schema: self._ask(
                        provider, task, system, text, schema
                    ),
                    lambda task, outcome, reply, detail: self._log(
                        provider, task, outcome, reply, detail
                    ),
                )
                if verdict.passed:
                    return question, verdict.checks
                if verdict.problem == "unavailable":
                    return None
                regenerations += 1
                if verdict.problem != "key_disagrees":
                    self._log(
                        provider, QUESTION_TASK, "invalid", result, verdict.problem or "check"
                    )
                continue
            solved = self._ask(
                provider,
                SOLVE_TASK,
                ladder.SOLVE_SYSTEM,
                ladder.solve_prompt(
                    stem=question.stem,
                    options=question.options,
                    format_name=question.format,
                    spec=question.answer_spec,
                ),
                ladder.solve_schema(question.format),
            )
            if solved is None:
                return None
            if ladder.solver_agrees(solved.data, question):
                self._log(provider, SOLVE_TASK, "ok", solved, "agrees")
                return question, None
            regenerations += 1
            self._log(provider, SOLVE_TASK, "invalid", solved, "key_disagrees")
        return None

    def _queue_for_review(
        self,
        practice: LadderSession,
        step: LadderStep,
        question: ladder.GeneratedQuestion,
    ) -> None:
        """Keeps a copy for a person. It reaches the library only through them."""
        self._session.add(
            GeneratedReview(
                exam_code=practice.exam_code,
                subject=practice.subject,
                topic_id=practice.topic_id,
                topic_name=practice.topic_name,
                difficulty=step.difficulty,
                format=question.format,
                stem=question.stem,
                options=list(question.options),
                answer_index=question.answer_index,
                answer_spec=dict(question.answer_spec) if question.answer_spec else None,
                solution=list(question.solution),
            )
        )

    def _replace(
        self,
        practice: LadderSession,
        exam: ladder.ExamContext,
        step: LadderStep,
        steps: Sequence[LadderStep],
        same_model: Sequence[tuple[Question, Document]],
        topic_questions: Sequence[tuple[Question, Document]],
    ) -> None:
        """A question nobody could check gives way to a reviewed one: the library's, for the same
        chapter and level, then the learner's own."""
        if exam.strict and self._use_library_question(practice, exam, step, steps):
            return
        _set_marks(step, exam.marking)
        self._use_paper_question(step, steps, same_model, topic_questions)

    def _use_library_question(
        self,
        practice: LadderSession,
        exam: ladder.ExamContext,
        step: LadderStep,
        steps: Sequence[LadderStep],
    ) -> bool:
        if practice.topic_id is None:
            return False
        units = unit_topics(self._session, practice.exam_code)
        chapter = units.get(practice.topic_id)
        topics = [t for t, unit in units.items() if unit == chapter] if chapter else []
        used = {s.question_id for s in steps if s.question_id}
        formats = [
            *question_formats.SINGLE_ANSWER,
            *(ladder.NUMBERS if practice.new_formats else ()),
        ]
        found = self._session.scalars(
            select(Question)
            .join(LibraryEntry, LibraryEntry.question_id == Question.id)
            .options(selectinload(Question.options))
            .where(
                library_question(),
                Question.exam_code == practice.exam_code,
                Question.topic_id.in_(topics or [practice.topic_id]),
                Question.format.in_(formats),
                Question.key_outcome == "one",
                Question.translation_of_id.is_(None),
                Question.image_dependent.is_(False),
                Question.stem != "",
                Question.id.not_in(used),
                func.coalesce(LibraryEntry.observed_difficulty, LibraryEntry.difficulty)
                == ladder_rules.library_level(step.difficulty),
            )
            .order_by(LibraryEntry.seq)
        ).all()
        if not found:
            return False
        question = self._rng.choice(found)
        ordered = sorted(question.options, key=lambda o: o.position)
        one_option = question.format in question_formats.SINGLE_ANSWER
        step.source = "library"
        step.question_id = question.id
        step.stem = question.stem
        step.options = [o.text for o in ordered]
        step.answer_index = (
            next(
                (
                    i
                    for i, o in enumerate(ordered)
                    if o.position == question.correct_option_position
                ),
                None,
            )
            if one_option
            else None
        )
        step.format = ladder.SINGLE_CORRECT if one_option else question.format
        step.answer_spec = None if one_option else question.answer_spec
        step.solution = [question.explanation] if question.explanation else []
        step.shortcut = ""
        step.time_target_seconds = ladder.time_target(
            cast("ladder.Difficulty", step.difficulty), exam.base_time_seconds
        )
        _set_marks(step, exam.marking_for(step.format))
        return True

    def _use_paper_question(
        self,
        step: LadderStep,
        steps: Sequence[LadderStep],
        same_model: Sequence[tuple[Question, Document]],
        topic_questions: Sequence[tuple[Question, Document]],
    ) -> None:
        """Puts a real reviewed question on the step, same type first."""
        used = {s.question_id for s in steps}
        candidates = [
            (q, d)
            for q, d in [*same_model, *topic_questions]
            if q.id not in used
            and q.verification_status == VerificationStatus.VERIFIED
            and q.correct_option_position is not None
            and len(q.options) >= 2
        ]
        if not candidates:
            raise AIUnavailableError("This question could not be checked. Please try again.")
        question, document = candidates[0]
        ordered = sorted(question.options, key=lambda o: o.position)
        step.source = "paper"
        step.question_id = question.id
        step.stem = question.stem
        step.options = [o.text for o in ordered]
        step.answer_index = next(
            i for i, o in enumerate(ordered) if o.position == question.correct_option_position
        )
        step.solution = [question.explanation] if question.explanation else []
        step.shortcut = ""
        step.time_target_seconds = None
        step.paper_label = _paper_label(document)[:300]
        step.basis_papers = max(step.basis_papers, 1)

    def _topic_questions(
        self, exam_code: str, topic_id: uuid.UUID | None
    ) -> list[tuple[Question, Document]]:
        """The learner's own reviewed, text-only questions of the topic with their papers."""
        if topic_id is None:
            return []
        rows = self._session.execute(
            select(Question, Document)
            .join(Document, Document.id == Question.document_id)
            .options(selectinload(Question.options))
            .where(
                Question.owner_id == self._owner_id,
                Document.owner_id == self._owner_id,
                Question.exam_code == exam_code,
                Question.topic_id == topic_id,
                Question.origin == QuestionOrigin.SOURCE,
                Question.verification_status == VerificationStatus.VERIFIED,
                Question.image_dependent.is_(False),
                Question.stem != "",  # printed as a picture: nothing to send or show as text
            )
            .order_by(Question.created_at, Question.id)
        ).all()
        return [(q, d) for q, d in rows]

    # --- paper and typed ladders ------------------------------------------------------------

    def _other_basis(self, request: LadderStart, free: bool) -> LadderSession:
        """A ladder on a typed topic, or on questions from the learner's papers."""
        common = {
            "owner_id": self._owner_id,
            "exam_code": request.exam_code,
            "topic_id": None,
            "language": request.language,
            "new_formats": request.include_new_formats,
            "free": free,
        }
        if request.topic_name is not None:
            return LadderSession(
                **common,
                topic_name=request.topic_name,
                subject="",
                basis="typed",
                source_mix="web_only",
            )
        document_ids = None if request.all_papers else [request.document_id]
        questions = self._paper_questions(request.exam_code, document_ids)
        if (
            request.document_id is not None
            and not questions
            and not self._owns_paper(request.exam_code, request.document_id)
        ):
            raise InvalidReferenceError("Unknown paper for this exam.")
        reviewed = [q for q in questions if q[0].verification_status == VerificationStatus.VERIFIED]
        others = [q for q in questions if q[0].verification_status != VerificationStatus.VERIFIED]
        chosen, unreviewed = ladder.pick_paper_seeds(reviewed, others, self._rng)
        if not chosen:
            raise ConflictError(
                "ladder_no_paper_questions",
                "No question in this paper can be read as text yet. Review its questions first.",
            )
        sections = Counter(q.section for q, _ in chosen if q.section)
        name = chosen[0][1].original_filename if request.document_id else "All my papers"
        return LadderSession(
            **common,
            topic_name=name[:100],
            subject=(sections.most_common(1)[0][0] if sections else "")[:100],
            basis="paper" if request.document_id else "papers",
            document_id=request.document_id,
            seed_question_ids=[q.id for q, _ in chosen],
            unreviewed_seeds=unreviewed,
            source_mix="papers",
        )

    def _owns_paper(self, exam_code: str, document_id: uuid.UUID | None) -> bool:
        document = self._session.get(Document, document_id) if document_id else None
        return (
            document is not None
            and document.owner_id == self._owner_id
            and document.exam_code == exam_code
        )

    def _paper_questions(
        self, exam_code: str, document_ids: Sequence[uuid.UUID | None] | None
    ) -> list[tuple[Question, Document]]:
        """The learner's own questions a ladder can learn from: not rejected, multiple-choice,
        read as text (no question shown only as printed, no reading a person must check first).
        Unreviewed ones are included; they are only examples, never asked as they are."""
        query = (
            select(Question, Document)
            .join(Document, Document.id == Question.document_id)
            .options(selectinload(Question.options))
            .where(
                Question.owner_id == self._owner_id,
                Document.owner_id == self._owner_id,
                Document.exam_code == exam_code,
                Question.exam_code == exam_code,
                Question.origin == QuestionOrigin.SOURCE,
                Question.verification_status != VerificationStatus.REJECTED,
                Question.answer_type == "choice",
                Question.translation_of_id.is_(None),
                Question.image_dependent.is_(False),
                Question.stem != "",
                ~exists().where(
                    QuestionFigure.question_id == Question.id,
                    QuestionFigure.kind == FigureKind.ORIGINAL,
                ),
                ~exists().where(
                    QuestionIssue.question_id == Question.id,
                    QuestionIssue.resolved.is_(False),
                    QuestionIssue.code.in_(sorted(REVIEW_FIRST_CODES)),
                ),
            )
            .order_by(Document.created_at, Question.source_question_number, Question.id)
        )
        if document_ids is not None:
            query = query.where(Document.id.in_(document_ids))
        return [(q, d) for q, d in self._session.execute(query).all()]

    def _paper_choices(self, exam_code: str) -> list[LadderPaper]:
        counts: dict[uuid.UUID, list[int]] = {}
        documents: dict[uuid.UUID, Document] = {}
        for question, document in self._paper_questions(exam_code, None):
            documents[document.id] = document
            count = counts.setdefault(document.id, [0, 0])
            count[0] += 1
            count[1] += question.verification_status == VerificationStatus.VERIFIED
        ordered = sorted(documents.values(), key=lambda d: d.created_at, reverse=True)
        return [
            LadderPaper(
                document_id=d.id,
                name=d.original_filename,
                questions=counts[d.id][0],
                reviewed=counts[d.id][1],
            )
            for d in ordered
        ]

    def _basis_questions(self, practice: LadderSession) -> list[tuple[Question, Document]]:
        """What a step learns from: the topic's reviewed questions, or the paper ladder's picks."""
        if practice.basis not in PAPER_BASES:
            return self._topic_questions(practice.exam_code, practice.topic_id)
        rows = self._session.execute(
            select(Question, Document)
            .join(Document, Document.id == Question.document_id)
            .options(selectinload(Question.options))
            .where(
                Question.owner_id == self._owner_id,
                Question.id.in_(practice.seed_question_ids or []),
            )
            .order_by(Question.source_question_number, Question.id)
        ).all()
        return [(q, d) for q, d in rows]

    def _paper_seeds(self, questions: Sequence[tuple[Question, Document]]) -> list[ladder.Seed]:
        return [
            ladder.Seed(
                id=q.id,
                stem=q.stem,
                options=tuple(o.text for o in sorted(q.options, key=lambda o: o.position)),
                paper_id=d.id,
                paper=d.original_filename,
                year=d.exam_year if d.paper_date_status == "confirmed" else None,
            )
            for q, d in questions
        ]

    def _seeds(self, questions: Sequence[tuple[Question, Document]]) -> list[ladder.Seed]:
        groups = similar_groups(
            [
                StemItem(q.id, d.id, "topic", q.stem, q.format, q.passage_id is not None)
                for q, d in questions
            ]
        )
        clustered = {member for group in groups for member in group}
        seeds = [
            ladder.Seed(
                id=q.id,
                stem=q.stem,
                options=tuple(o.text for o in sorted(q.options, key=lambda o: o.position)),
                paper_id=d.id,
                paper=d.original_filename,
                year=d.exam_year if d.paper_date_status == "confirmed" else None,
            )
            for q, d in questions
        ]
        return ladder.pick_seeds(seeds, clustered)

    def _web_references(
        self, provider: AIProvider, practice: LadderSession, steps: Sequence[LadderStep]
    ) -> list[ladder.WebReference]:
        """Fetched once per session. A failed search just means papers only."""
        if practice.web_references is None:
            names = list(dict.fromkeys(s.model_name for s in steps if s.model_name))
            query = ladder.web_query(
                exam_name=self._exam(practice.exam_code).short_name
                or self._exam(practice.exam_code).name,
                stage=self._context(practice).stage,
                topic=practice.topic_name,
                models=names,
            )
            hits = []
            try:
                hits = provider.search_web(query=query, max_results=ladder.WEB_REFERENCES)
                self._log(provider, SEARCH_TASK, "ok", AIResult({}), f"{len(hits)} results")
            except AIProviderError as exc:
                logger.warning("Ladder web search failed: %s", exc.reason)
                self._log(provider, SEARCH_TASK, "error", AIResult({}), exc.reason)
            practice.web_references = [
                {"title": h.title, "url": h.url, "snippet": h.snippet} for h in hits
            ]
            self._session.commit()
        return [
            ladder.WebReference(r["title"], r["url"], r["snippet"])
            for r in practice.web_references or []
        ]

    # --- answering ---------------------------------------------------------------------------

    def answer(
        self, session_id: uuid.UUID, round_number: int, number: int, body: LadderAnswer
    ) -> LadderStepRead:
        """Marks the step. The first answer is final, as in practice."""
        self._load(session_id)
        step = self._session.get(LadderStep, (session_id, round_number, number))
        if step is None:
            raise NotFoundError("Step not found.")
        if step.source is None:
            raise ConflictError("step_not_ready", "This question isn't ready yet.")
        if step.correct is None:
            answer = _answer_of(step, body)
            step.selected_index = body.selected_index
            step.response = {"text": body.typed_answer} if body.typed_answer else body.response
            step.correct, step.marks_awarded = ladder.mark(
                format_name=step.format,
                spec=step.answer_spec,
                answer_index=step.answer_index,
                answer=answer,
                marking=_marking(step),
            )
            step.time_spent_ms = body.time_spent_ms
            step.answered_at = self._now()
            self._session.commit()
        return _step_read(step)

    # --- helpers -----------------------------------------------------------------------------

    def _require_provider(self) -> AIProvider:
        if self._provider is None:
            raise AIDisabledError("AI assistance is not configured on this server.")
        return self._provider

    def _context(self, practice: LadderSession) -> ladder.ExamContext:
        return exam_context(
            self._session,
            self._exam(practice.exam_code),
            subject=practice.subject,
            topic_id=practice.topic_id,
            new_formats=practice.new_formats,
            today=self._now().date(),
        )

    def _exam(self, code: str) -> Exam:
        exam = ExamRepository(self._session).get_visible(code, self._owner_id)
        if exam is None:
            raise InvalidReferenceError(f"Unknown exam '{code}'.")
        return exam

    def _load(self, session_id: uuid.UUID) -> LadderSession:
        practice = self._session.get(LadderSession, session_id)
        if practice is None or practice.owner_id != self._owner_id:
            raise NotFoundError("Ladder not found.")
        return practice

    def _steps(self, session_id: uuid.UUID) -> list[LadderStep]:
        return list(
            self._session.scalars(
                select(LadderStep)
                .where(LadderStep.session_id == session_id)
                .order_by(LadderStep.round_number, LadderStep.step)
            )
        )

    def _round(
        self, practice: LadderSession, number: int, steps: Sequence[LadderStep]
    ) -> LadderRoundRead:
        return LadderRoundRead(
            session_id=practice.id,
            round_number=number,
            topic_name=practice.topic_name,
            subject=practice.subject,
            source_mix=practice.source_mix,
            basis=practice.basis,
            unreviewed_seeds=practice.unreviewed_seeds,
            steps=[_step_read(s) for s in steps],
        )

    def _ask(
        self, provider: AIProvider, task: str, system: str, prompt: str, schema: dict[str, Any]
    ) -> AIResult | None:
        """One AI call; None when the provider failed (logged)."""
        try:
            return provider.complete_json(
                system=system, prompt=prompt, schema=dict(schema), max_tokens=MAX_TOKENS
            )
        except AIProviderError as exc:
            logger.warning("Ladder %s call failed: %s", task, exc.reason)
            self._log(provider, task, "error", AIResult({}), exc.reason)
            return None

    def _log(
        self,
        provider: AIProvider,
        task: str,
        outcome: str,
        result: AIResult,
        detail: str,
        *,
        created: int = 0,
    ) -> None:
        self._session.add(
            AIGeneration(
                owner_id=self._owner_id,
                task=task,
                provider=provider.name,
                model=provider.model,
                prompt_version=PROMPT_VERSION,
                outcome=outcome,
                detail=detail[:300],
                input_tokens=result.input_tokens,
                output_tokens=result.output_tokens,
                items_created=created,
                items_rejected=1 if outcome == "invalid" else 0,
            )
        )
        self._session.flush()


def _set_marks(step: LadderStep, marking: SectionMarking | None) -> None:
    if marking is not None:
        step.marks_correct = marking.marks_correct
        step.marks_wrong = marking.marks_wrong
        step.partial_rule = dict(marking.partial) if marking.partial else None


def _marking(step: LadderStep) -> tuple[float, float, dict[str, Any] | None] | None:
    if step.marks_correct is None or step.marks_wrong is None:
        return None
    return step.marks_correct, step.marks_wrong, step.partial_rule


def _answer_of(step: LadderStep, body: LadderAnswer) -> Answer:
    """The answer in the shape its format takes, or an error when it can't be one."""
    if step.format in question_formats.TYPED_SPEC_FORMATS:
        if body.typed_answer is None:
            raise InvalidReferenceError("Type your answer.")
        return body.typed_answer
    if step.format in question_formats.RESPONSE_FORMATS:
        spec = step.answer_spec or {}
        count = len(step.options or [])
        if not question_formats.valid_response(step.format, spec, body.response, count):
            raise InvalidReferenceError("That answer doesn't fit this question.")
        return body.response or {}
    if body.selected_index is None or body.selected_index >= len(step.options or []):
        raise InvalidReferenceError("That option doesn't exist.")
    return body.selected_index


def _planned(step: LadderStep) -> ladder.PlannedStep:
    return ladder.PlannedStep(
        cast("ladder.Difficulty", step.difficulty),
        ladder.PlanModel(step.model_name) if step.model_name else None,
        ladder.PlanModel(step.second_model_name) if step.second_model_name else None,
    )


def _pattern_id(model: ladder.PlanModel | None) -> uuid.UUID | None:
    return model.id if model is not None and isinstance(model.id, uuid.UUID) else None


def _paper_label(document: Document) -> str:
    year = document.exam_year if document.paper_date_status == "confirmed" else None
    return f"{document.original_filename} {year}" if year else document.original_filename


def _step_read(step: LadderStep) -> LadderStepRead:
    """The answer and solution appear only once the learner has answered."""
    answered = step.correct is not None
    marks = step.marks_awarded
    return LadderStepRead(
        round_number=step.round_number,
        step=step.step,
        difficulty=step.difficulty,
        model_name=step.model_name,
        second_model_name=step.second_model_name,
        ready=step.source is not None,
        source=step.source,
        basis_papers=step.basis_papers,
        basis_web=step.basis_web,
        paper_label=step.paper_label,
        checks=step.checks,
        stem=step.stem,
        options=step.options,
        time_target_seconds=step.time_target_seconds,
        format=step.format,
        format_data=cast(
            "dict[str, list[str]] | None",
            question_formats.public_data(step.format, step.answer_spec),
        ),
        result=LadderResult(
            selected_index=step.selected_index,
            correct=step.correct is True,
            answer_index=step.answer_index,
            solution=step.solution or [],
            shortcut=step.shortcut or "",
            time_spent_ms=step.time_spent_ms,
            response=step.response,
            answer_lines=ladder.answer_lines(step.format, step.answer_spec, step.options or []),
            partly_right=step.correct is False and marks is not None and marks > 0,
            marks=marks,
            marks_possible=step.marks_correct,
        )
        if answered
        else None,
    )
