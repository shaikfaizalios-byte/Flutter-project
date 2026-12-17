import uuid
from datetime import datetime
from typing import Annotated, Any, Literal

from pydantic import BaseModel, ConfigDict, Field, StringConstraints

from app.schemas.question import FigureRead, OptionRead, PassageRead


class PracticeCreate(BaseModel):
    """Untimed practice. Without filters it is a mixed session."""

    model_config = ConfigDict(extra="forbid")

    exam_code: Annotated[str, StringConstraints(max_length=32)] | None = None
    subject: Annotated[str, StringConstraints(max_length=100)] | None = None
    section: Annotated[str, StringConstraints(max_length=120)] | None = None
    topic_id: uuid.UUID | None = None
    pattern_id: uuid.UUID | None = None
    # Questions not yet reviewed are excluded unless the learner opts in (and are labelled).
    fresh_variant_ids: list[uuid.UUID] | None = Field(default=None, min_length=1, max_length=200)
    include_unverified: bool = False
    # AI-generated questions are excluded unless the learner opts in (and are labelled).
    # Mock tests never use them.
    include_ai: bool = False
    # Formats beyond one option or a typed text. Only apps that can show them ask for them.
    include_new_formats: bool = False
    # Verified questions from the shared bank (papers the operator shared, labelled as such).
    include_shared: bool = True
    count: int = Field(default=10, ge=1, le=100)
    # A timed drill: the app shows a timer per question with this target (it stops nothing).
    per_question_seconds: int | None = Field(default=None, ge=5, le=600)
    duration_minutes: int | None = Field(default=None, ge=1, le=600)


class OfflineQuestion(BaseModel):
    """A practice question saved on the device, with its answer, for practising offline."""

    id: uuid.UUID
    exam_code: str | None
    section: str | None
    subject: str | None
    topic_id: uuid.UUID | None
    pattern_id: uuid.UUID | None
    stem: str
    passage: PassageRead | None
    options: list[OptionRead]
    answer_type: Literal["choice", "typed"]
    correct_position: int | None
    typed_answer: str | None
    typed_answer_numeric: bool
    explanation: str | None  # from the paper (AI explanations stay online)
    shared: bool
    shared_source: str | None
    document_filename: str | None
    page: int | None
    question_number: int | None
    library_source: str | None = None


class OfflinePack(BaseModel):
    questions: list[OfflineQuestion]
    limit: int
    generated_at: datetime


class OfflineAnswer(BaseModel):
    model_config = ConfigDict(extra="forbid")

    question_id: uuid.UUID
    selected_position: int | None = Field(default=None, ge=1, le=6)
    typed_answer: (
        Annotated[str, StringConstraints(strip_whitespace=True, min_length=1, max_length=100)]
        | None
    ) = None
    answered_at: datetime | None = None
    time_spent_ms: int | None = Field(default=None, ge=0, le=24 * 3600 * 1000)


class OfflineSessionUpload(BaseModel):
    """A practice session done offline on the device. The server checks every answer again;
    the device's own marking is never trusted."""

    model_config = ConfigDict(extra="forbid")

    client_id: uuid.UUID  # made on the device; re-uploads of the same session are ignored
    exam_code: Annotated[str, StringConstraints(max_length=32)] | None = None
    started_at: datetime
    finished_at: datetime
    items: list[OfflineAnswer] = Field(min_length=1, max_length=100)


class MockCreate(BaseModel):
    model_config = ConfigDict(extra="forbid")

    exam_format_code: Annotated[str, StringConstraints(min_length=1, max_length=64)]
    # This app can show question formats beyond one option or a typed text.
    include_new_formats: bool = False
    # One section of the paper, on its share of the time. Not the exam's own format.
    section: Annotated[str, StringConstraints(min_length=1, max_length=120)] | None = None
    # The learner declares (in the app) that the format's compensatory time for candidates
    # with disabilities applies to them. Not stored beyond this attempt's added minutes.
    compensatory_time: bool = False
    # This week's fixed paper: the same shared-bank questions for every learner, so it can be
    # compared. Not with `section`.
    weekly: bool = False


class AnswerUpdate(BaseModel):
    model_config = ConfigDict(extra="forbid")

    selected_position: int | None = Field(default=None, ge=1, le=6)
    # The answer of a typed-in question (instead of selected_position).
    typed_answer: (
        Annotated[str, StringConstraints(strip_whitespace=True, min_length=1, max_length=100)]
        | None
    ) = None
    # The answer of a format with its own (app/domain/question_formats.py).
    response: dict[str, Any] | None = None
    # Monotonic per device (e.g. microseconds since epoch). Older updates are ignored.
    client_seq: int = Field(ge=0)
    time_spent_ms: int | None = Field(default=None, ge=0, le=24 * 3600 * 1000)
    # Computer-based mocks only. None leaves the mark as it was.
    marked_for_review: bool | None = None
    # Seen and left without saving: the saved answer stays, and the time counts.
    visit: bool = False


class Feedback(BaseModel):
    correct_position: int | None  # None for a typed-in question
    correct_typed_answer: str | None = None  # the expected answer of a typed-in question
    correct_spec: dict[str, Any] | None = None  # the answer of a format with its own
    is_correct: bool | None
    explanation: str | None
    # "source": from the paper (or the reviewer); "ai": AI-generated (an AI question's own
    # explanation, or an approved AI explanation for a source question).
    explanation_origin: Literal["source", "ai"] | None
    percent_right: int | None = None  # from real attempts only, once there are enough
    accepted_positions: list[int] | None = None  # the key accepts each of these
    key_note: Literal["dropped", "several", "changed"] | None = None


class ItemSource(BaseModel):
    document_filename: str | None
    page: int | None
    question_number: int | None
    # Shared bank question: where the shared paper came from (the file name is not shown).
    shared_source: str | None = None


class TranslationRead(BaseModel):
    """The question in another language, linked by a reviewer. Options keep their position."""

    language: str
    stem: str
    options: list[str]


class QuestionAnalysis(BaseModel):
    position: int
    section: str | None
    topic: str | None
    status: Literal["correct", "wrong", "unattempted", "dropped"]
    marks: float
    time_ms: int | None
    marked: bool


class ChapterAccuracy(BaseModel):
    subject: str
    name: str
    correct: int
    wrong: int
    unattempted: int
    time_ms: int


class MockHistoryRow(BaseModel):
    session_id: uuid.UUID
    submitted_at: datetime | None
    score: float
    max_score: float
    current: bool


class PercentileRead(BaseModel):
    """From real PrepLoop attempts only: each opted-in account's first attempt at this fixed
    paper."""

    percent: int
    accounts: int


class PercentileWaiting(BaseModel):
    """A fixed paper whose percentile needs more first attempts before it is shown."""

    accounts: int
    needed: int


class PercentileSettings(BaseModel):
    opt_in: bool
    # First attempts by opted-in learners a fixed paper needs before a percentile is shown.
    min_accounts: int


class PercentileSettingsUpdate(BaseModel):
    model_config = ConfigDict(extra="forbid")

    opt_in: bool


class MockAnalysis(BaseModel):
    questions: list[QuestionAnalysis]
    chapters: list[ChapterAccuracy]
    history: list[MockHistoryRow]  # the learner's attempts at this paper, oldest first
    percentile: PercentileRead | None
    # The attempt was this week's fixed paper (the only kind that can have a percentile).
    fixed_paper: bool = False
    # A fixed paper, opted in, but too few first attempts yet.
    percentile_waiting: PercentileWaiting | None = None


MistakeReason = Literal["didnt_know", "calculation", "misread", "time", "guessed"]


class MistakeReasonUpdate(BaseModel):
    model_config = ConfigDict(extra="forbid")

    reason: MistakeReason | None  # null clears it


class SessionItemRead(BaseModel):
    # official_pyq, original_expert or original_ai_verified, for a curated library question.
    library_source: str | None = None
    marked_for_review: bool = False
    visited: bool = False
    position: int
    question_id: uuid.UUID | None
    section: str | None
    subject: str | None
    stem: str | None  # None if the question was deleted after the session started
    options: list[OptionRead]
    format: str = "single_correct"
    # What the format lists for the learner (never its answer): match and ordering items.
    format_data: dict[str, list[str]] | None = None
    translations: list[TranslationRead] = []
    # Figures cropped from the source paper (fetch via /questions/{question_id}/figures/{id}).
    figures: list[FigureRead]
    passage: PassageRead | None
    origin: Literal["source", "ai", "library"] | None
    verified: bool
    source: ItemSource
    bookmarked: bool
    # From the shared bank (another account's paper): read-only, can't be bookmarked.
    shared: bool = False
    selected_position: int | None
    answer_type: Literal["choice", "typed"] = "choice"
    typed_answer: str | None = None  # what the learner typed
    response: dict[str, Any] | None = None  # the answer of a format with its own
    # Whether the expected typed answer is a number (show a number keyboard).
    typed_answer_numeric: bool = False
    # Practice: shown once answered. Mock: shown only after submission.
    feedback: Feedback | None
    # The learner's own reason for a wrong answer, once they gave one.
    mistake_reason: MistakeReason | None = None


class TallyRead(BaseModel):
    correct: int
    wrong: int
    unattempted: int
    partial: int = 0  # earned some marks under the exam's partial rule
    dropped: int = 0  # dropped by the key: marks to everyone
    score: float
    max_score: float
    accuracy: float | None
    explanation: str


class SectionResult(TallyRead):
    name: str
    # From the format, when it states one. The exam's own cutoffs may differ each year.
    cutoff: float | None = None
    cleared: bool | None = None


class TopicResult(TallyRead):
    topic_id: str
    name: str


class SessionResult(TallyRead):
    time_taken_seconds: int
    marking_note: str
    remarked: bool = False  # marked again with the final key
    sections: list[SectionResult]
    topics: list[TopicResult]


class FormatRef(BaseModel):
    code: str
    name: str


class SectionRead(BaseModel):
    """One timed section of a sectionally timed mock (positions inclusive, 1-based)."""

    name: str
    first_position: int
    last_position: int
    minutes: int


class SectionAdvance(BaseModel):
    """Finish the open section early. ``from_section`` makes retries harmless: nothing
    happens unless that section is still the open one."""

    model_config = ConfigDict(extra="forbid")

    from_section: int = Field(ge=0)


class SessionRead(BaseModel):
    id: uuid.UUID
    mode: Literal["practice", "mock", "diagnostic"]
    status: Literal["active", "submitted"]
    exam_code: str | None
    exam_format: FormatRef | None
    started_at: datetime
    deadline_at: datetime | None
    submitted_at: datetime | None
    submit_reason: Literal["user", "time_up", "offline"] | None
    server_now: datetime
    remaining_seconds: int | None
    item_count: int
    answered_count: int
    items: list[SessionItemRead]
    result: SessionResult | None
    # A computer-based mock's rules, as the attempt keeps them.
    cbt: dict[str, Any] | None = None
    sectional: str | None = None  # one section of the paper, not the whole of it
    # A timed drill's target per question (from PracticeCreate), shown as a timer.
    per_question_seconds: int | None = None
    # Minutes of compensatory time this attempt added (declared by the learner).
    compensatory_minutes: int | None = None
    # Sectionally timed mocks only: the sections in order, the open one (index; equal to the
    # number of sections once all are closed) and when it closes. Questions of sections not
    # open yet come without their content; closed sections can't be answered.
    sections: list[SectionRead] = []
    current_section: int | None = None
    section_deadline_at: datetime | None = None


class SessionSummary(BaseModel):
    id: uuid.UUID
    mode: Literal["practice", "mock", "diagnostic"]
    status: Literal["active", "submitted"]
    exam_code: str | None
    exam_format_name: str | None
    started_at: datetime
    submitted_at: datetime | None
    item_count: int
    score: float | None
    max_score: float | None


class SessionList(BaseModel):
    items: list[SessionSummary]
    total: int


class AnswerAck(BaseModel):
    position: int
    selected_position: int | None
    typed_answer: str | None = None
    response: dict[str, Any] | None = None
    applied: bool  # False when the update was older than the stored one or the answer is locked
    feedback: Feedback | None


class SectionAvailability(BaseModel):
    subject: str
    needed: int
    available: int


class MockAvailability(BaseModel):
    exam_format_code: str
    exam_code: str
    name: str
    available: bool
    # Facts the format does not state (English); a mock can't start until they are verified.
    format_problems: list[str] = []
    total_questions: int
    duration_minutes: int | None
    negative_marks_per_wrong: float | None
    penalty_fraction: float | None = None  # of the question's marks, instead of a fixed mark
    sections: list[SectionAvailability]
    # The notice gives the section split as only indicative: real papers may vary.
    section_counts_indicative: bool = False
    computer_based: bool = False
    sectional_timing: bool = False
    # The format's compensatory time for candidates with disabilities, when it states one.
    compensatory_minutes_per_hour: int | None = None
    compensatory_reference: str | None = None
    # The shared bank has enough reviewed questions for this week's fixed paper.
    weekly_available: bool = False
    weekly_label: str | None = None  # ISO week, e.g. "2026-W47"


class QuestionHistory(BaseModel):
    question_id: uuid.UUID
    attempts: int
    correct: int
    wrong: int
    last_result: Literal["correct", "wrong"] | None
    last_answered_at: datetime | None
    bookmarked: bool
