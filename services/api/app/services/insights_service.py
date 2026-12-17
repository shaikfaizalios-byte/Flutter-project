"""Which topics and question types (patterns) repeat across papers: the learner's own,
the shared bank (papers the operator shared, verified questions only), or both.

Counts come only from source questions in papers this account imported (never AI questions,
never rejected ones), so every number states its basis: how many papers, which years.
Reviewed classifications (confirmed topic / pattern) are counted apart from unreviewed
suggestions, and year breakdowns use confirmed paper dates only. Wording-similarity groups
are reported separately as suggestions.
"""

import hashlib
import json
import uuid
from collections import Counter, defaultdict
from collections.abc import Collection, Hashable, Iterable, Mapping, Sequence
from dataclasses import dataclass
from datetime import UTC, date, datetime
from typing import Literal

from sqlalchemy import and_, or_, select
from sqlalchemy.dialects.postgresql import insert
from sqlalchemy.orm import Session

from app.domain.counting import MIN_PAPERS_TO_NAME, unit_key
from app.domain.errors import InvalidReferenceError, NotFoundError
from app.domain.similarity import THRESHOLD, StemItem, group_evidence, similar_groups
from app.models.document import Document
from app.models.question import (
    Question,
    QuestionOrigin,
    QuestionPattern,
    Topic,
    TopicStatus,
    VerificationStatus,
)
from app.models.repeat_analysis import RepeatDecision
from app.schemas.insights import (
    NameSuggestion,
    NotRepeated,
    PapersBasis,
    PatternGap,
    PatternRepeat,
    RepeatCounts,
    RepeatsReport,
    SimilarGroup,
    SimilarQuestion,
    TopicRef,
    TopicRepeat,
    YearCount,
)
from app.services.exam_profiles import profile_for
from app.services.patterns import visible_pattern
from app.services.shared_bank import shared_question
from app.services.syllabus_tree_service import syllabus_scope
from app.services.topic_service import visible_topics

MAX_SIMILAR_GROUPS = 50
RECENT_PAPERS = 3  # the "seen in recent papers" window: the most recent dated papers

RepeatScope = Literal["mine", "shared", "all"]
EXCERPT_CHARS = 160


@dataclass(frozen=True, slots=True)
class _Row:
    id: uuid.UUID
    document_id: uuid.UUID
    number: int | None
    stem: str
    subject: str | None
    topic_id: uuid.UUID | None
    topic_status: str
    pattern_id: uuid.UUID | None
    pattern_status: str
    verified: bool
    marks: float | None
    answer_format: str
    passage_based: bool


def _counts(
    rows: Iterable[_Row],
    years: dict[uuid.UUID, int],
    units: Mapping[uuid.UUID, Hashable],
    recent: Collection[uuid.UUID] | None = None,
) -> RepeatCounts:
    rows = list(rows)
    per_year = Counter(years[r.document_id] for r in rows if r.document_id in years)
    marks = [r.marks for r in rows if r.marks is not None]
    in_recent = (
        len({units[r.document_id] for r in rows if r.document_id in recent}) if recent else None
    )
    return RepeatCounts(
        questions=len(rows),
        papers=len({units[r.document_id] for r in rows}),
        marks=sum(marks) if marks else None,
        years=[YearCount(year=y, questions=n) for y, n in sorted(per_year.items())],
        last_seen_year=max(per_year) if per_year else None,
        in_recent_papers=in_recent,
    )


def _excerpt(stem: str) -> str:
    flat = " ".join(stem.split())
    return flat if len(flat) <= EXCERPT_CHARS else flat[: EXCERPT_CHARS - 1].rstrip() + "…"


class InsightsService:
    def __init__(self, session: Session, owner_id: uuid.UUID) -> None:
        self._session = session
        self._owner_id = owner_id

    @staticmethod
    def _fingerprint(first: str, second: str) -> str:
        return hashlib.sha256(json.dumps([first, second], ensure_ascii=False).encode()).hexdigest()

    def review_pair(self, a: uuid.UUID, b: uuid.UUID, same_method: bool) -> None:
        if a == b:
            raise InvalidReferenceError("Choose two different questions.")
        pair = self._session.scalars(
            select(Question)
            .where(
                Question.id.in_([a, b]),
                Question.owner_id == self._owner_id,
                Question.origin == QuestionOrigin.SOURCE,
            )
            .order_by(Question.id)
            .with_for_update()
        ).all()
        if len(pair) != 2:
            raise NotFoundError("Source question not found.")
        first, second = pair
        if first.document_id == second.document_id:
            raise InvalidReferenceError("Choose questions from two different source documents.")
        values = dict(
            fingerprint=self._fingerprint(first.stem, second.stem), same_method=same_method
        )
        stmt = insert(RepeatDecision).values(
            owner_id=self._owner_id, first_id=first.id, second_id=second.id, **values
        )
        self._session.execute(
            stmt.on_conflict_do_update(
                index_elements=["owner_id", "first_id", "second_id"], set_=values
            )
        )
        self._session.commit()

    def repeats(self, exam_code: str | None, scope: RepeatScope = "mine") -> RepeatsReport:
        stmt = (
            select(
                Question.id,
                Question.document_id,
                Question.source_question_number,
                Question.stem,
                Question.subject,
                Question.topic_id,
                Question.topic_status,
                Question.pattern_id,
                Question.pattern_status,
                Question.verification_status,
                Question.marks,
                Question.format,
                Question.passage_id.is_not(None),
            )
            .join(Document, Document.id == Question.document_id)
            .where(
                Question.origin == QuestionOrigin.SOURCE,
                Question.verification_status != VerificationStatus.REJECTED,
                Question.translation_of_id.is_(None),
                Document.duplicate_of_id.is_(None),
            )
        )
        mine = and_(Question.owner_id == self._owner_id, Document.owner_id == self._owner_id)
        if scope == "mine":
            stmt = stmt.where(mine)
        elif scope == "shared":
            stmt = stmt.where(shared_question())
        else:
            stmt = stmt.where(or_(mine, shared_question()))
        if exam_code:
            stmt = stmt.where(Question.exam_code == exam_code)
        rows = [
            _Row(
                id=r[0],
                document_id=r[1],  # joined on documents: never null here
                number=r[2],
                stem=r[3],
                subject=r[4],
                topic_id=r[5],
                topic_status=r[6],
                pattern_id=r[7],
                pattern_status=r[8],
                verified=r[9] == VerificationStatus.VERIFIED,
                marks=r[10],
                answer_format=r[11],
                passage_based=r[12],
            )
            for r in self._session.execute(stmt.order_by(Question.document_id, Question.id)).all()
            if r[1] is not None
        ]
        paper_ids = {r.document_id for r in rows}
        documents = (
            self._session.scalars(select(Document).where(Document.id.in_(paper_ids))).all()
            if paper_ids
            else []
        )
        years = {
            d.id: d.exam_year
            for d in documents
            if d.paper_date_status == "confirmed" and d.exam_year is not None
        }
        # The most recent dated papers: the window "seen in recent papers" counts against.
        dated_documents = sorted(
            (d for d in documents if d.id in years),
            key=lambda d: (d.exam_year or 0, d.exam_date or date.min),
            reverse=True,
        )
        recent = (
            {d.id for d in dated_documents[:RECENT_PAPERS]}
            if len(dated_documents) >= RECENT_PAPERS
            else None
        )
        counting_unit = profile_for(self._session, exam_code).counting_unit
        units: dict[uuid.UUID, Hashable] = {
            d.id: unit_key(
                counting_unit,
                d.id,
                confirmed=d.paper_date_status == "confirmed",
                exam_date=d.exam_date,
                exam_shift=d.exam_shift,
                session_label=d.session_label,
            )
            for d in documents
        }
        counted = len(set(units.values()))
        dated = len({units[paper] for paper in years})
        # Shared papers are named by their recorded source, never the publisher's file name.
        filenames = {
            d.id: d.original_filename if d.owner_id == self._owner_id else (d.shared_source or "")
            for d in documents
        }
        topics = {t.id: t for t in self._session.scalars(select(Topic)).all()}
        patterns = {
            p.id: p
            for p in self._session.scalars(
                select(QuestionPattern).where(visible_pattern(self._owner_id))
            ).all()
        }

        stems = {row.id: row.stem for row in rows}
        reviewed = {
            frozenset((decision.first_id, decision.second_id)): decision.same_method
            for decision in self._session.scalars(
                select(RepeatDecision).where(RepeatDecision.owner_id == self._owner_id)
            )
            if decision.first_id in stems
            and decision.second_id in stems
            and decision.fingerprint
            == self._fingerprint(stems[decision.first_id], stems[decision.second_id])
        }
        rejected = {pair for pair, agrees in reviewed.items() if not agrees}
        return RepeatsReport(
            exam_code=exam_code,
            scope=scope,
            papers=PapersBasis(
                total=counted,
                dated=dated,
                undated=counted - dated,
                years=sorted(set(years.values())),
            ),
            topics=self._topics(rows, years, topics, patterns, units, recent),
            similar_groups=self._similar(rows, years, filenames, topics, units, reviewed, rejected),
            similarity_threshold=THRESHOLD,
            not_repeated=self._not_repeated(rows, exam_code, patterns, documents, years)
            if exam_code
            else NotRepeated(),
            counting_unit=counting_unit,
            name_suggestions=self._to_name(rows, years, filenames, topics, units, rejected)
            if scope == "mine"
            else [],
        )

    def _not_repeated(
        self,
        rows: list[_Row],
        exam_code: str,
        patterns: dict[uuid.UUID, QuestionPattern],
        documents: Sequence[Document],
        years: dict[uuid.UUID, int],
    ) -> NotRepeated:
        """Topics of the exam that no question in these papers has (confirmed or suggested),
        and question types of the topics that did appear which none has. The syllabus is the
        one in force for those papers; its topics since removed are marked dropped."""
        if not rows:
            return NotRepeated()
        seen_topics = {
            r.topic_id
            for r in rows
            if r.topic_id is not None and r.topic_status != TopicStatus.UNASSIGNED
        }
        seen_patterns = {
            r.pattern_id
            for r in rows
            if r.pattern_id is not None and r.pattern_status != TopicStatus.UNASSIGNED
        }
        exam_topics = visible_topics(self._session, self._owner_id, exam_code)
        names = {t.id: t.name for t in exam_topics}
        this_year = datetime.now(UTC).year
        scope = syllabus_scope(
            self._session,
            self._owner_id,
            exam_code,
            {years.get(d.id, this_year) for d in documents},
        )
        return NotRepeated(
            not_seen=[
                TopicRef(
                    topic_id=t.id, subject=t.subject, name=t.name, dropped=t.id in scope.dropped
                )
                for t in exam_topics
                if t.id not in seen_topics and t.id not in scope.out_of_scope
            ],
            patterns_not_seen=sorted(
                (
                    PatternGap(
                        pattern_id=p.id,
                        topic_id=p.topic_id,
                        topic_name=names[p.topic_id],
                        name=p.name,
                    )
                    for p in patterns.values()
                    if p.topic_id in seen_topics
                    and p.topic_id in names
                    and p.id not in seen_patterns
                ),
                key=lambda g: (g.topic_name, g.name),
            ),
            questions_without_topic=sum(
                r.topic_id is None or r.topic_status == TopicStatus.UNASSIGNED for r in rows
            ),
        )

    @staticmethod
    def _topics(
        rows: list[_Row],
        years: dict[uuid.UUID, int],
        topics: dict[uuid.UUID, Topic],
        patterns: dict[uuid.UUID, QuestionPattern],
        units: Mapping[uuid.UUID, Hashable],
        recent: Collection[uuid.UUID] | None,
    ) -> list[TopicRepeat]:
        by_topic: dict[uuid.UUID, list[_Row]] = defaultdict(list)
        for row in rows:
            if row.topic_id is not None and row.topic_id in topics:
                by_topic[row.topic_id].append(row)
        result = []
        for topic_id, topic_rows in by_topic.items():
            topic = topics[topic_id]
            confirmed = [r for r in topic_rows if r.topic_status == TopicStatus.CONFIRMED]
            unreviewed = sum(r.topic_status == TopicStatus.SUGGESTED for r in topic_rows)
            pattern_rows: dict[uuid.UUID, list[_Row]] = defaultdict(list)
            for r in topic_rows:
                pattern = patterns.get(r.pattern_id) if r.pattern_id else None
                if pattern is not None and pattern.topic_id == topic_id:
                    pattern_rows[pattern.id].append(r)
            pattern_items = []
            patterned: set[uuid.UUID] = set()
            for pattern_id, p_rows in pattern_rows.items():
                p_confirmed = [
                    r
                    for r in p_rows
                    if r.pattern_status == TopicStatus.CONFIRMED
                    and r.topic_status == TopicStatus.CONFIRMED
                ]
                patterned.update(r.id for r in p_confirmed)
                pattern_items.append(
                    PatternRepeat(
                        pattern_id=pattern_id,
                        name=patterns[pattern_id].name,
                        confirmed=_counts(p_confirmed, years, units, recent),
                        unreviewed=len(p_rows) - len(p_confirmed),
                    )
                )
            pattern_items.sort(
                key=lambda p: (-p.confirmed.papers, -p.confirmed.questions, -p.unreviewed, p.name)
            )
            result.append(
                TopicRepeat(
                    topic_id=topic_id,
                    subject=topic.subject,
                    name=topic.name,
                    confirmed=_counts(confirmed, years, units, recent),
                    unreviewed=unreviewed,
                    patterns=pattern_items,
                    without_pattern=sum(r.id not in patterned for r in confirmed),
                )
            )
        result.sort(
            key=lambda t: (-t.confirmed.papers, -t.confirmed.questions, -t.unreviewed, t.name)
        )
        return result

    @staticmethod
    def _to_name(
        rows: list[_Row],
        years: dict[uuid.UUID, int],
        filenames: dict[uuid.UUID, str],
        topics: dict[uuid.UUID, Topic],
        units: Mapping[uuid.UUID, Hashable],
        rejected: Collection[frozenset[uuid.UUID]],
    ) -> list[NameSuggestion]:
        """Alike questions in enough papers with a confirmed topic and no confirmed model."""
        open_rows = [
            r
            for r in rows
            if r.topic_id in topics
            and r.topic_status == TopicStatus.CONFIRMED
            and r.pattern_status != TopicStatus.CONFIRMED
        ]
        by_id = {r.id: r for r in open_rows}
        items = [
            StemItem(
                r.id, units[r.document_id], r.topic_id, r.stem, r.answer_format, r.passage_based
            )
            for r in open_rows
        ]
        found = []
        for ids in similar_groups(items, rejected=rejected):
            members = [by_id[i] for i in ids]  # type: ignore[index]
            papers = len({units[m.document_id] for m in members})
            if papers < MIN_PAPERS_TO_NAME or len({m.topic_id for m in members}) != 1:
                continue
            topic = topics[members[0].topic_id]  # type: ignore[index]
            found.append(
                NameSuggestion(
                    topic_id=topic.id,
                    topic_name=topic.name,
                    papers=papers,
                    questions=[
                        SimilarQuestion(
                            question_id=m.id,
                            document_id=m.document_id,
                            document_filename=filenames.get(m.document_id, ""),
                            exam_year=years.get(m.document_id),
                            question_number=m.number,
                            stem_excerpt=_excerpt(m.stem),
                            verified=m.verified,
                        )
                        for m in members
                    ],
                )
            )
        return found[:MAX_SIMILAR_GROUPS]

    @staticmethod
    def _similar(
        rows: list[_Row],
        years: dict[uuid.UUID, int],
        filenames: dict[uuid.UUID, str],
        topics: dict[uuid.UUID, Topic],
        units: Mapping[uuid.UUID, Hashable],
        reviewed: Mapping[frozenset[uuid.UUID], bool],
        rejected: Collection[frozenset[uuid.UUID]],
    ) -> list[SimilarGroup]:
        by_id = {r.id: r for r in rows}
        items = [
            StemItem(
                id=r.id,
                paper_id=units[r.document_id],
                # Compare within a topic (suggested or confirmed), else within the subject.
                block=("topic", r.topic_id) if r.topic_id else ("subject", r.subject),
                stem=r.stem,
                answer_format=r.answer_format,
                passage_based=r.passage_based,
            )
            for r in rows
        ]
        groups = []
        for ids in similar_groups(items, rejected=rejected)[:MAX_SIMILAR_GROUPS]:
            members = [by_id[i] for i in ids]  # type: ignore[index]
            topic_ids = {m.topic_id for m in members if m.topic_id}
            topic = topics.get(next(iter(topic_ids))) if len(topic_ids) == 1 else None
            subjects = {m.subject for m in members if m.subject}
            groups.append(
                SimilarGroup(
                    evidence=group_evidence([m.stem for m in members]),
                    subject=topic.subject if topic else (next(iter(subjects), None)),
                    topic_name=topic.name if topic else None,
                    papers=len({units[m.document_id] for m in members}),
                    years=sorted({years[m.document_id] for m in members if m.document_id in years}),
                    questions=[
                        SimilarQuestion(
                            reviewed_with_first=reviewed.get(
                                frozenset((members[0].id, m.id)), False
                            ),
                            question_id=m.id,
                            document_id=m.document_id,
                            document_filename=filenames.get(m.document_id, ""),
                            exam_year=years.get(m.document_id),
                            question_number=m.number,
                            stem_excerpt=_excerpt(m.stem),
                            verified=m.verified,
                        )
                        for m in members
                    ],
                )
            )
        return groups
