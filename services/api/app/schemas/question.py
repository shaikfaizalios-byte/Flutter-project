import uuid
from datetime import date, datetime
from typing import Annotated, Any, Literal

from pydantic import BaseModel, ConfigDict, Field, StringConstraints

from app.schemas.language import Language

VerificationLiteral = Literal["unverified", "verified", "rejected"]


class TopicRead(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: uuid.UUID
    subject: str
    name: str


class PatternRead(BaseModel):
    """A named question type within a topic."""

    model_config = ConfigDict(from_attributes=True)

    id: uuid.UUID
    topic_id: uuid.UUID
    name: str
    own: bool = False  # the learner's own, not the shared list


class ExamFormatSection(BaseModel):
    part: str
    subject: str
    questions: int
    max_marks: int | None = None
    # Sectional timer from the notice, when it sets one (mocks keep one overall timer).
    timer_minutes: int | None = None
    # Stated only where the format differs from its general marking.
    marks_wrong: float | None = None
    marks_unanswered: float | None = None
    cutoff: float | None = None
    attempt_limit: int | None = None  # "attempt any n of these"
    formats: list[str] | None = None  # the question formats of this section


class ExamFormatRead(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    code: str
    exam_code: str
    stage: str
    name: str
    sections: list[ExamFormatSection]
    sections_in_fixed_order: bool
    total_questions: int
    duration_minutes: int | None
    negative_marks_per_wrong: float | None
    source_title: str
    source_url: str
    source_reference: str
    source_published_on: date
    verified_on: date | None
    # draft formats are never returned; retired ones still describe older papers.
    status: Literal["verified", "retired"] = "verified"
    effective_from: date | None = None
    effective_to: date | None = None
    question_types: list[str] = ["choice"]
    # Each section has its own timer and sections are taken in order (mocks enforce it).
    sectional_timing: bool = False
    # The notice says its section-wise question counts are only indicative.
    section_counts_indicative: bool = False


class OptionRead(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    position: int
    label: str
    text: str


class FigureRead(BaseModel):
    """An image cropped from the question's source PDF page (fetch it from
    ``/questions/{question_id}/figures/{id}``)."""

    model_config = ConfigDict(from_attributes=True)

    id: uuid.UUID
    # stem: a figure in the question; option: an option that is a figure;
    # original: the whole question as printed (its text could not be read in full).
    kind: Literal["stem", "option", "original"]
    # A cacheable link (a CDN may serve it), for figures every learner may see; else null and the
    # figure is fetched from the signed-in endpoint.
    url: str | None = None
    option_position: int | None
    page_number: int
    width: int
    height: int
    # pdf: found by PrepLoop in the PDF; reviewer: marked on the page by a reviewer.
    source: Literal["pdf", "reviewer"] = "pdf"


class FigureCreate(BaseModel):
    """A region of one of the paper's pages to keep as a figure of the question. ``box`` is
    [left, top, right, bottom] as fractions of the page (0 = left/top edge, 1 = right/bottom)."""

    model_config = ConfigDict(extra="forbid")

    page_number: int = Field(ge=1)
    box: list[float] = Field(min_length=4, max_length=4)
    kind: Literal["stem", "option", "original"] = "stem"
    option_position: int | None = Field(default=None, ge=1, le=6)


class IssueRead(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: uuid.UUID
    code: str
    detail: str
    resolved: bool


class SubPart(BaseModel):
    model_config = ConfigDict(extra="forbid")

    label: Annotated[str, StringConstraints(strip_whitespace=True, min_length=1, max_length=10)]
    text: Annotated[str, StringConstraints(strip_whitespace=True, min_length=1, max_length=5000)]
    marks: float | None = Field(default=None, ge=0, le=1000)


class OfficialKeyResult(BaseModel):
    stage: Literal["provisional", "final"]
    applied: int
    several: int
    dropped: int
    missing: list[int]  # question numbers the key doesn't cover
    problems: list[str]
    sessions_remarked: int


class SectionCountRead(BaseModel):
    section: str
    expected: int
    found: int


class ImportCheckRead(BaseModel):
    ok: bool
    sections: list[SectionCountRead]
    problems: list[str]


class BulkAssign(BaseModel):
    model_config = ConfigDict(extra="forbid")

    question_ids: list[uuid.UUID] = Field(min_length=1, max_length=500)
    topic_id: uuid.UUID | None = None
    pattern_id: uuid.UUID | None = None
    verification_status: VerificationLiteral | None = None


class BulkAssignResult(BaseModel):
    updated: int
    failed: list[uuid.UUID]


class AnswerKeyUpdate(BaseModel):
    """The official key of one question. Left out: the answer stays as it is."""

    model_config = ConfigDict(extra="forbid")

    stage: Literal["provisional", "final"] | None
    outcome: Literal["one", "several", "dropped"] = "one"
    accepted_positions: list[int] | None = Field(default=None, max_length=10)
    correct_option_position: int | None = Field(default=None, ge=1, le=10)
    typed_answer: Annotated[str, StringConstraints(max_length=100)] | None = None
    answer_spec: dict[str, Any] | None = None


class KeySaved(BaseModel):
    question: "QuestionRead"
    sessions_remarked: int


class TranslationLink(BaseModel):
    model_config = ConfigDict(extra="forbid")

    question_id: uuid.UUID | None


class PassageKindUpdate(BaseModel):
    model_config = ConfigDict(extra="forbid")

    kind: Literal["passage", "chart", "table", "case"]


class PassageRead(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: uuid.UUID
    kind: str = "passage"
    text: str
    first_question: int | None
    last_question: int | None
    source_pages: list[int]


class AIProvenance(BaseModel):
    """How an AI question was made. AI questions are never official questions."""

    provider: str
    model: str
    prompt_version: str
    source_question_id: uuid.UUID | None
    source_note: str | None


class AIExplanationRead(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: uuid.UUID
    question_id: uuid.UUID
    text: str
    language: Language
    model_confident: bool
    provider: str
    model: str
    prompt_version: str
    status: Literal["draft", "approved", "rejected"]
    edited: bool
    created_at: datetime
    reviewed_at: datetime | None


class VerifyCleanResult(BaseModel):
    verified: int  # questions verified now
    left_for_review: int  # unverified questions that still need a reviewer


class PaperAnswerRead(BaseModel):
    """The answer the paper gave when PrepLoop first read the question (all null: the paper
    gave none)."""

    source: Literal["answer_key", "inline"] | None
    option_position: int | None
    option_label: str | None
    option_text: str | None
    typed_answer: str | None
    written_answer: str | None


class QuestionRead(BaseModel):
    id: uuid.UUID
    origin: Literal["source", "ai", "library"]
    exam_code: str | None
    section: str | None
    subject: str | None
    topic: TopicRead | None
    topic_status: Literal["unassigned", "suggested", "confirmed"]
    topic_suggested_by: Literal["keywords", "ai"] | None
    # Why it was suggested ("Matched ..." or the AI model), while the topic is suggested.
    topic_suggestion_reason: str | None
    # Question type within the topic; suggested by keyword rules, confirmed by a reviewer.
    pattern: PatternRead | None
    pattern_status: Literal["unassigned", "suggested", "confirmed"]
    pattern_suggestion_reason: str | None
    stem: str
    language: Language
    document_id: uuid.UUID | None
    document_filename: str | None
    source_question_number: int | None
    source_pages: list[int]
    passage: PassageRead | None
    options: list[OptionRead]
    correct_option_position: int | None
    # "choice": pick an option; "typed": type the answer in (TITA), see typed_answer.
    answer_type: Literal["choice", "typed", "written"]
    format: str
    answer_spec: dict[str, Any] | None
    translation_of_id: uuid.UUID | None = None
    marks: float | None = None
    word_limit: int | None = None
    sub_parts: list[dict[str, Any]] | None = None
    choice_group: str | None = None
    typed_answer: str | None
    # Whether typed_answer is a number (the app shows a number keyboard).
    typed_answer_numeric: bool
    answer_source: str | None
    # "written" questions: the answer as written in the notes (no options).
    model_answer: str | None = None
    # "ai": read out of the paper by AI (compare with the source page before verifying).
    extracted_by: Literal["rules", "ai"]
    explanation: str | None
    image_dependent: bool
    figures: list[FigureRead]
    verification_status: VerificationLiteral
    key_stage: Literal["provisional", "final"] | None = None
    key_outcome: Literal["one", "several", "dropped"] = "one"
    accepted_positions: list[int] | None = None
    key_changed: bool = False  # the final key differs from the provisional one
    verified_at: datetime | None
    issues: list[IssueRead]
    open_issue_count: int
    # Set for origin = ai.
    ai: AIProvenance | None
    # Latest AI explanation that is not rejected (source questions without an explanation).
    ai_explanation: AIExplanationRead | None
    created_at: datetime
    updated_at: datetime
    # Shared bank: a question from a paper the operator shared with every learner. It is
    # read-only for everyone but its owner; `shared_source` says where the paper came from.
    read_only: bool = False
    shared_source: str | None = None
    # Where the current answer comes from: "paper" (its answer key or printed with the
    # question, as read), "reviewer" (set or changed in review), "ai" (AI-generated
    # question), "none" (no answer yet). A reviewer's answer is never shown as the paper's.
    answer_origin: Literal["paper", "reviewer", "ai", "none"] = "none"
    # official_pyq, original_expert or original_ai_verified, for a curated library question.
    library_source: str | None = None
    # What the paper said, when the current answer is a reviewer's and the question's
    # history goes back to its reading (null when it doesn't: read before history began).
    paper_answer: PaperAnswerRead | None = None


class SnapshotOption(BaseModel):
    label: str
    text: str


class QuestionSnapshotRead(BaseModel):
    stem: str
    options: list[SnapshotOption]
    answer_type: Literal["choice", "typed", "written"]
    # Snapshots from before formats have neither.
    format: str = "single_correct"
    answer_spec: dict[str, Any] | None = None
    correct_option_position: int | None
    typed_answer: str | None
    model_answer: str | None
    answer_source: str | None
    explanation: str | None


class QuestionRevisionRead(BaseModel):
    """One entry of a question's history (oldest first): its state after the action."""

    model_config = ConfigDict(from_attributes=True)

    id: uuid.UUID
    # extracted: read from the paper; generated: written by AI; baseline: the state when
    # history began (earlier edits unknown); edited: changed in review.
    action: Literal["extracted", "generated", "baseline", "edited"]
    actor: Literal["rules", "ai", "reviewer", "migration"]
    changed: list[str]
    snapshot: QuestionSnapshotRead
    created_at: datetime


class QuestionList(BaseModel):
    items: list[QuestionRead]
    total: int
    limit: int
    offset: int


OptionText = Annotated[str, StringConstraints(strip_whitespace=True, max_length=2000)]
Label = Annotated[str, StringConstraints(strip_whitespace=True, min_length=1, max_length=8)]


class OptionInput(BaseModel):
    model_config = ConfigDict(extra="forbid")

    label: Label
    text: OptionText


class QuestionUpdate(BaseModel):
    """Reviewer edits. Only fields present are changed; null clears nullable fields."""

    model_config = ConfigDict(extra="forbid")

    stem: (
        Annotated[str, StringConstraints(strip_whitespace=True, min_length=1, max_length=10_000)]
        | None
    ) = None
    options: list[OptionInput] | None = Field(default=None, min_length=2, max_length=6)
    correct_option_position: int | None = Field(default=None, ge=1, le=6)
    answer_type: Literal["choice", "typed", "written"] | None = None
    # How it is answered, and the answer of a format that keeps its own (question_formats.py).
    format: str | None = None
    answer_spec: dict[str, Any] | None = None
    marks: float | None = Field(default=None, ge=0, le=1000)
    word_limit: int | None = Field(default=None, ge=1, le=20_000)
    sub_parts: list[SubPart] | None = Field(default=None, max_length=30)
    choice_group: Annotated[str, StringConstraints(strip_whitespace=True, max_length=20)] | None = (
        None
    )
    typed_answer: (
        Annotated[str, StringConstraints(strip_whitespace=True, min_length=1, max_length=100)]
        | None
    ) = None
    model_answer: (
        Annotated[str, StringConstraints(strip_whitespace=True, min_length=1, max_length=20_000)]
        | None
    ) = None
    explanation: Annotated[str, StringConstraints(max_length=10_000)] | None = None
    section: Annotated[str, StringConstraints(strip_whitespace=True, max_length=120)] | None = None
    subject: Annotated[str, StringConstraints(strip_whitespace=True, max_length=100)] | None = None
    topic_id: uuid.UUID | None = None
    # Must belong to the question's topic (after any topic change in the same request).
    pattern_id: uuid.UUID | None = None
    image_dependent: bool | None = None
    verification_status: VerificationLiteral | None = None


class PaperDateRead(BaseModel):
    exam_year: int | None
    exam_date: date | None
    exam_shift: int | None
    status: Literal["unknown", "suggested", "confirmed"]
    reason: str | None  # why it was suggested (while suggested)


class ParseSummary(BaseModel):
    document_id: uuid.UUID
    segmentation_status: Literal["pending", "completed", "failed"]
    questions_found: int
    verified: int
    rejected: int
    with_open_issues: int
    missing_answers: int
    image_dependent: int
    with_figures: int
    unreadable_text: int
    topics_suggested: int
    topics_unassigned: int
    # Unassigned questions the AI has not been asked about yet.
    topics_ai_pending: int
    # Questions with a suggested (not yet accepted) pattern.
    patterns_suggested: int
    # Questions with a topic but no pattern, not yet sent to the AI for one.
    patterns_ai_pending: int = 0
    sections: list[str]
    paper_date: PaperDateRead
    exam_format: ExamFormatRead | None
    document_issues: list[IssueRead]
    # Reading with AI: none | queued | running | completed | failed, pages read so far.
    page_count: int = 0
    ai_read_status: Literal["none", "queued", "running", "completed", "failed"] = "none"
    ai_read_pages_done: int = 0
    ai_read_error: str | None = None
    read_by_ai: int = 0  # questions read out of the paper by AI
    # The rules' result suggests the layout could not be read reliably: offer "Read with AI".
    ai_read_suggested: bool = False


class TopicAcceptResult(BaseModel):
    accepted: int  # topics confirmed
    patterns_accepted: int = 0


class DocumentFormatUpdate(BaseModel):
    model_config = ConfigDict(extra="forbid")

    exam_format_code: str | None


KeySaved.model_rebuild()
