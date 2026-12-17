import uuid
from collections.abc import Iterator
from contextlib import contextmanager
from typing import Annotated, Any

from fastapi import APIRouter, Depends, File, Form, Request, UploadFile, status
from sqlalchemy import event
from sqlalchemy.orm import Session

from app.api.deps import CurrentUser, client_key
from app.api.v1.endpoints.documents import guard_upload
from app.core.config import Settings, get_settings
from app.database.session import DbSession
from app.integrations.ai import AIProvider
from app.models.ai import AIGeneration
from app.models.ladder import LadderSession
from app.schemas.ai import (
    AIStatus,
    AnswerCheckRead,
    AnswerCheckRequest,
    ExplanationReview,
    GenerateQuestionsRequest,
    GenerateQuestionsResult,
    PaperPatternsResult,
    PaperTopicsResult,
    QuestionReport,
    QuickAnswer,
    QuickAnswerRequest,
    SearchAnswer,
    SearchAnswerRequest,
    SolutionRead,
    SolutionRequest,
    TopicDraft,
    TopicLessonRead,
    TopicQuizRead,
    TopicQuizRequest,
    TopicRequest,
    TopicSuggestionResult,
)
from app.schemas.current_affairs import CurrentAffairsDraft, CurrentAffairsText
from app.schemas.document import DocumentRead
from app.schemas.errors import ErrorResponse
from app.schemas.language import Language
from app.schemas.question import AIExplanationRead, QuestionRead
from app.services.ai_service import AIService
from app.services.current_affairs_service import CurrentAffairsService
from app.services.plus_service import PlusService
from app.services.question_service import QuestionService

router = APIRouter(
    tags=["ai"],
    responses={503: {"model": ErrorResponse, "description": "Database or AI not available"}},
)

AI_ERRORS: dict[int | str, dict[str, Any]] = {
    403: {"model": ErrorResponse, "description": "PrepLoop Plus required (plus_required)"},
    404: {"model": ErrorResponse, "description": "Not found"},
    409: {"model": ErrorResponse, "description": "Not in a state that allows this"},
    422: {"model": ErrorResponse, "description": "Not eligible for AI assistance"},
    429: {
        "model": ErrorResponse,
        "description": "Too many AI requests, or the monthly allowance is used (ai_allowance_used)",
    },
    502: {"model": ErrorResponse, "description": "AI provider failed; retry later"},
}


@contextmanager
def _track_action(
    session: Session, plus: PlusService, action: uuid.UUID | None, *, queued: bool = False
) -> Iterator[None]:
    """Release a reservation if no useful AI output was produced, except for queued jobs."""
    used = False

    def observe(db: Session, _flush_context: object, _instances: object) -> None:
        nonlocal used
        used = used or any(
            isinstance(row, AIGeneration) and row.outcome in ("ok", "partial") for row in db.new
        )

    if action is not None:
        event.listen(session, "before_flush", observe)
    try:
        yield
    except BaseException:
        plus.release_action(action)
        raise
    else:
        if action is not None and not (used or queued):
            plus.release_action(action)
    finally:
        if action is not None:
            event.remove(session, "before_flush", observe)
        session.info.pop("ai_allowance_action", None)


def get_ai_provider(request: Request) -> AIProvider | None:
    provider: AIProvider | None = request.app.state.ai_provider
    return provider


def get_ai_service(
    session: DbSession,
    provider: Annotated[AIProvider | None, Depends(get_ai_provider)],
    settings: Annotated[Settings, Depends(get_settings)],
    user: CurrentUser,
) -> AIService:
    return AIService(session, user.id, provider, settings)


def guard_ai(
    request: Request,
    user: CurrentUser,
    session: DbSession,
    settings: Annotated[Settings, Depends(get_settings)],
    provider: Annotated[AIProvider | None, Depends(get_ai_provider)],
) -> Iterator[None]:
    """Calls that reach the AI provider: rate limit per account (cost and abuse), then PrepLoop
    Plus (active subscription, allowance left). Without a provider the endpoint itself answers
    that AI is off."""
    request.app.state.ai_rate_limiter.check(client_key(request, user))
    plus = PlusService(session, user.id, settings)
    action = plus.reserve_action() if provider is not None else None
    queued = request.url.path.endswith("/read") and "/ai/documents/" in request.url.path
    with _track_action(session, plus, action, queued=queued):
        yield


def limit_ai_rate(
    request: Request,
    user: CurrentUser,
    session: DbSession,
    settings: Annotated[Settings, Depends(get_settings)],
    provider: Annotated[AIProvider | None, Depends(get_ai_provider)],
) -> Iterator[None]:
    """The per-account rate limit alone, for calls that decide about Plus themselves."""
    request.app.state.ai_rate_limiter.check(client_key(request, user))
    action = None
    plus = PlusService(session, user.id, settings)
    # Starting/planning a ladder does not call AI. Its free first round stays free.
    if provider is not None and request.url.path.endswith("/generate"):
        try:
            session_id = uuid.UUID(request.path_params.get("session_id", ""))
        except ValueError:
            session_id = None
        ladder_session = session.get(LadderSession, session_id) if session_id else None
        round_number = int(request.path_params.get("round_number", 0))
        if (
            ladder_session is not None
            and ladder_session.owner_id == user.id
            and not (ladder_session.free and round_number == 1)
        ):
            action = plus.reserve_action()
    with _track_action(session, plus, action):
        yield


Service = Annotated[AIService, Depends(get_ai_service)]
Limited = [Depends(guard_ai)]
RateLimited = [Depends(limit_ai_rate)]


@router.get("/ai/status", response_model=AIStatus, summary="Whether AI assistance is available")
def ai_status(service: Service) -> AIStatus:
    return service.status()


@router.post(
    "/ai/questions/{question_id}/explanation",
    response_model=AIExplanationRead,
    status_code=status.HTTP_201_CREATED,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="Draft an AI explanation for a verified source question without one",
)
def draft_explanation(question_id: uuid.UUID, service: Service) -> AIExplanationRead:
    return service.draft_explanation(question_id)


@router.patch(
    "/ai/explanations/{explanation_id}",
    response_model=AIExplanationRead,
    responses=AI_ERRORS,
    summary="Approve (optionally edited) or reject an AI explanation",
)
def review_explanation(
    explanation_id: uuid.UUID, body: ExplanationReview, service: Service
) -> AIExplanationRead:
    return service.review_explanation(explanation_id, body)


@router.post(
    "/ai/questions/generate",
    response_model=GenerateQuestionsResult,
    status_code=status.HTTP_201_CREATED,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="Generate unverified AI practice questions from a verified question or a concept",
)
def generate_questions(body: GenerateQuestionsRequest, service: Service) -> GenerateQuestionsResult:
    return service.generate_questions(body)


@router.post(
    "/ai/exams/{exam_code}/topic-draft",
    response_model=TopicDraft,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="Draft a topic list for an exam from your imported questions (nothing is saved)",
)
def draft_topics(exam_code: str, service: Service) -> TopicDraft:
    return service.draft_topics(exam_code)


@router.post(
    "/ai/documents/{document_id}/topic-suggestions",
    response_model=PaperTopicsResult,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="Suggest topics for a paper's questions that have none (call again while "
    "'remaining' > 0)",
)
def suggest_paper_topics(document_id: uuid.UUID, service: Service) -> PaperTopicsResult:
    return service.suggest_paper_topics(document_id)


@router.post(
    "/ai/documents/{document_id}/pattern-suggestions",
    response_model=PaperPatternsResult,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="Suggest question types (patterns) for a paper's questions that have none "
    "(call again while 'remaining' > 0)",
)
def suggest_paper_patterns(document_id: uuid.UUID, service: Service) -> PaperPatternsResult:
    return service.suggest_paper_patterns(document_id)


@router.post(
    "/ai/questions/{question_id}/topic-suggestion",
    response_model=TopicSuggestionResult,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="Suggest a topic from the taxonomy for a question without one",
)
def suggest_topic(question_id: uuid.UUID, service: Service) -> TopicSuggestionResult:
    return service.suggest_topic(question_id)


@router.post(
    "/ai/quick-answer",
    response_model=QuickAnswer,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="A short AI answer to a search no imported question matched (nothing is saved)",
)
def quick_answer(body: QuickAnswerRequest, service: Service) -> QuickAnswer:
    return service.quick_answer(body)


@router.post(
    "/ai/topic-lesson",
    response_model=TopicLessonRead,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="A short AI lesson on a topic for a learner new to it (nothing is saved)",
)
def topic_lesson(body: TopicRequest, service: Service) -> TopicLessonRead:
    return service.topic_lesson(body)


@router.post(
    "/ai/topic-quiz",
    response_model=TopicQuizRead,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="AI questions to check a topic the learner already knows (nothing is saved)",
)
def topic_quiz(body: TopicQuizRequest, service: Service) -> TopicQuizRead:
    return service.topic_quiz(body)


@router.post(
    "/ai/questions/{question_id}/answer-check",
    response_model=AnswerCheckRead,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="Check the learner's own answer with AI, against the paper's answer (nothing saved)",
)
def check_answer(
    question_id: uuid.UUID, body: AnswerCheckRequest, service: Service
) -> AnswerCheckRead:
    return service.check_answer(question_id, body)


@router.post(
    "/ai/questions/{question_id}/solution",
    response_model=SolutionRead,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="An on-demand step-by-step solution for a verified question with an answer "
    "(nothing is stored; 'simple' explains in plain words)",
)
def solve_question(question_id: uuid.UUID, body: SolutionRequest, service: Service) -> SolutionRead:
    return service.solve_question(question_id, body)


@router.post(
    "/ai/documents/{document_id}/read",
    response_model=DocumentRead,
    status_code=status.HTTP_202_ACCEPTED,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="Read this paper's questions with AI (queued; pages are sent to the AI provider)",
)
def read_paper(document_id: uuid.UUID, service: Service) -> DocumentRead:
    return service.queue_paper_read(document_id)


@router.post(
    "/ai/search-answer",
    response_model=SearchAnswer,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="Answer a search only from your own material, with the sources it cites",
)
def search_answer(body: SearchAnswerRequest, service: Service) -> SearchAnswer:
    return service.search_answer(body)


@router.post(
    "/questions/{question_id}/report",
    response_model=QuestionRead,
    responses={404: {"model": ErrorResponse, "description": "Not found"}},
    summary="Report a question as wrong or unclear (sends it back to review)",
)
def report_question(
    question_id: uuid.UUID, body: QuestionReport, session: DbSession, user: CurrentUser
) -> QuestionRead:
    return QuestionService(session, user.id).report(question_id, body.reason, body.note)


def get_current_affairs_service(
    session: DbSession,
    provider: Annotated[AIProvider | None, Depends(get_ai_provider)],
    settings: Annotated[Settings, Depends(get_settings)],
    user: CurrentUser,
) -> CurrentAffairsService:
    return CurrentAffairsService(session, user.id, provider, settings)


CurrentAffairs = Annotated[CurrentAffairsService, Depends(get_current_affairs_service)]


@router.post(
    "/ai/current-affairs/text",
    response_model=CurrentAffairsDraft,
    dependencies=Limited,
    responses=AI_ERRORS,
    summary="Draft current affairs cards from pasted text (nothing is saved)",
)
def current_affairs_text(body: CurrentAffairsText, service: CurrentAffairs) -> CurrentAffairsDraft:
    return service.from_text(body.exam_code, body.text, body.language)


@router.post(
    "/ai/current-affairs/pdf",
    response_model=CurrentAffairsDraft,
    dependencies=[*Limited, Depends(guard_upload)],
    responses=AI_ERRORS,
    summary="Draft current affairs cards from a PDF the learner chose (nothing is saved)",
)
def current_affairs_pdf(
    request: Request,
    service: CurrentAffairs,
    file: Annotated[UploadFile, File(description="A PDF of news or current affairs")],
    exam_code: Annotated[str, Form(max_length=32)],
    language: Annotated[Language, Form()] = "en",
) -> CurrentAffairsDraft:
    return service.from_pdf(
        exam_code,
        file.file,
        file.filename or "document.pdf",
        language,
        ocr=request.app.state.ocr_engine,
        temp_dir=request.app.state.document_storage.temp_dir(),
    )
