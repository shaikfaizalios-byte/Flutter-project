"""PrepLoop Plus: status per account, the monthly AI allowance count, development-only test
subscriptions, operator grants (CLI) and the staging/production guard."""

from collections.abc import Callable, Iterator
from concurrent.futures import ThreadPoolExecutor
from datetime import UTC, datetime, timedelta
from typing import Any

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import delete
from sqlalchemy.orm import Session

from app.api.v1.endpoints.plus import get_plus_service
from app.cli import plus as plus_cli
from app.core.config import Settings
from app.domain import ai_content
from app.domain.errors import AIAllowanceUsedError
from app.integrations.storage import LocalDocumentStorage
from app.main import create_app
from app.models.ai import AIGeneration
from app.models.plus import AIAllowanceAction, Subscription, WebPayment
from app.models.user import User
from app.services.plus_service import PlusService, month_bounds
from app.services.web_billing_service import take_back
from tests.conftest import auth_headers, make_user
from tests.fakes import FakeAIProvider

NOW = datetime(2026, 10, 21, 9, 0, tzinfo=UTC)


class Clock:
    def __init__(self) -> None:
        self.now = NOW

    def __call__(self) -> datetime:
        return self.now


ClientFactory = Callable[..., TestClient]


@pytest.fixture
def clock() -> Clock:
    return Clock()


@pytest.fixture
def make_client(
    settings: Settings,
    db_engine: Any,
    db_session: Session,
    storage: LocalDocumentStorage,
    clock: Clock,
) -> Iterator[ClientFactory]:
    from app.database.session import get_session

    clients: list[TestClient] = []

    def build(user: User, **overrides: Any) -> TestClient:
        configured = settings.model_copy(update=overrides)
        app = create_app(configured, engine=db_engine, storage=storage)
        app.dependency_overrides[get_session] = lambda: db_session
        app.dependency_overrides[get_plus_service] = lambda: PlusService(
            db_session, user.id, configured, now=clock
        )
        client = TestClient(app, raise_server_exceptions=False, headers=auth_headers(user))
        client.__enter__()
        clients.append(client)
        return client

    yield build
    for client in clients:
        client.__exit__(None, None, None)


def log_ai(db: Session, user: User, outcome: str, at: datetime) -> None:
    db.add(
        AIGeneration(
            owner_id=user.id,
            task="quick_answer",
            provider="fake",
            model="fake-model-1",
            prompt_version=ai_content.PROMPT_VERSION,
            outcome=outcome,
            detail="",
            input_tokens=1,
            output_tokens=1,
            items_created=0,
            items_rejected=0,
            created_at=at,
        )
    )
    db.flush()


def test_status_counts_this_months_successful_ai_requests(
    make_client: ClientFactory, db_session: Session, user: User
) -> None:
    log_ai(db_session, user, "ok", NOW - timedelta(days=2))
    log_ai(db_session, user, "partial", NOW - timedelta(days=1))
    log_ai(db_session, user, "error", NOW - timedelta(days=1))  # failed: not counted
    log_ai(db_session, user, "ok", datetime(2026, 9, 30, 23, 0, tzinfo=UTC))  # last month
    other = make_user(db_session, "other@example.com")
    log_ai(db_session, other, "ok", NOW)

    body = make_client(user, plus_ai_monthly_allowance=250).get("/api/v1/me/plus").json()
    assert body == {
        "active": False,
        "source": None,
        "active_until": None,
        "ai_used_this_month": 2,
        "ai_monthly_allowance": 250,
        "period_resets_at": "2026-11-01T00:00:00Z",
        "ai_allowance_period": "month",
        "test_mode": False,
        "purchases_available": False,
        "play_product_ids": [],
        "play_account_id": None,
        "web_offer": None,
    }


def test_test_subscriptions_only_in_test_mode(
    make_client: ClientFactory, clock: Clock, user: User
) -> None:
    refused = make_client(user).post("/api/v1/me/plus/test", json={"days": 7})
    assert refused.status_code == 409
    assert refused.json()["error"]["code"] == "plus_test_disabled"

    api = make_client(user, plus_test_mode=True)
    started = api.post("/api/v1/me/plus/test", json={"days": 7}).json()
    assert (started["active"], started["source"], started["test_mode"]) == (True, "test", True)
    assert started["active_until"] == "2026-10-28T09:00:00Z"
    assert api.post("/api/v1/me/plus/test", json={"days": 0}).status_code == 422
    assert api.post("/api/v1/me/plus/test", json={"days": 40}).status_code == 422

    clock.now = NOW + timedelta(days=8)
    assert api.get("/api/v1/me/plus").json()["active"] is False  # ran out
    api.post("/api/v1/me/plus/test", json={})  # default 7 days, restarted
    assert api.get("/api/v1/me/plus").json()["active"] is True
    assert api.delete("/api/v1/me/plus/test").json()["active"] is False


def test_operator_grants_are_not_replaced_by_test_ones(
    make_client: ClientFactory, db_session: Session, user: User
) -> None:
    db_session.add(
        Subscription(
            owner_id=user.id, plan="plus", source="operator", active_until=NOW + timedelta(days=30)
        )
    )
    db_session.flush()
    api = make_client(user, plus_test_mode=True)
    assert api.get("/api/v1/me/plus").json()["source"] == "operator"
    conflict = api.post("/api/v1/me/plus/test", json={"days": 3})
    assert conflict.json()["error"]["code"] == "plus_active"
    assert api.delete("/api/v1/me/plus/test").json()["source"] == "operator"  # kept

    other = make_user(db_session, "other@example.com")
    assert make_client(other).get("/api/v1/me/plus").json()["active"] is False


def test_operator_cli_grants_shows_and_revokes(
    db_session: Session, user: User, monkeypatch: pytest.MonkeyPatch, capsys: Any
) -> None:
    class Maker:
        def __call__(self) -> "Maker":
            return self

        def __enter__(self) -> Session:
            return db_session

        def __exit__(self, *exc: object) -> None:
            return None

    monkeypatch.setattr(plus_cli, "build_engine", lambda settings: object())
    monkeypatch.setattr(plus_cli, "build_sessionmaker", lambda engine: Maker())

    assert plus_cli.main(["grant", "Learner@Example.com", "--days", "30", "--note", "beta"]) == 0
    sub = db_session.get(Subscription, user.id)
    assert sub is not None and (sub.source, sub.note) == ("operator", "beta")
    assert plus_cli.main(["show", user.email]) == 0
    assert "plus (operator) active" in capsys.readouterr().out
    assert plus_cli.main(["grant", user.email, "--days", "0"]) == 2
    assert plus_cli.main(["revoke", user.email]) == 0
    assert db_session.get(Subscription, user.id) is None
    assert plus_cli.main(["show", "nobody@example.com"]) == 1


def test_month_bounds_and_the_staging_guard() -> None:
    assert month_bounds(datetime(2026, 12, 31, 23, 59, tzinfo=UTC)) == (
        datetime(2026, 12, 1, tzinfo=UTC),
        datetime(2027, 1, 1, tzinfo=UTC),
    )
    with pytest.raises(ValueError, match="PLUS_TEST_MODE"):
        Settings(
            _env_file=None,
            environment="staging",
            auth_secret="s" * 40,
            rate_limit_backend="postgres",
            email_backend="smtp",
            smtp_host="smtp.example.com",
            smtp_from="PrepLoop <no-reply@example.com>",
            plus_test_mode=True,
        )


@pytest.fixture
def gated(
    settings: Settings,
    db_engine: Any,
    db_session: Session,
    storage: LocalDocumentStorage,
    user: User,
) -> Iterator[tuple[TestClient, FakeAIProvider]]:
    """An app whose AI requests need PrepLoop Plus (the real default)."""
    from app.database.session import get_session

    ai = FakeAIProvider()
    app = create_app(
        settings.model_copy(update={"plus_required_for_ai": True, "plus_ai_monthly_allowance": 3}),
        engine=db_engine,
        storage=storage,
        ai_provider=ai,
    )
    app.dependency_overrides[get_session] = lambda: db_session
    with TestClient(app, raise_server_exceptions=False, headers=auth_headers(user)) as client:
        yield client, ai


def ask(client: TestClient) -> Any:
    return client.post("/api/v1/ai/quick-answer", json={"text": "what is a percentage"})


def test_paid_web_period_counts_learner_actions_and_enforces_300(
    gated: tuple[TestClient, FakeAIProvider], db_session: Session, user: User
) -> None:
    client, ai = gated
    now = datetime.now(UTC)
    payment = WebPayment(
        owner_id=user.id,
        provider="razorpay",
        environment="staging",
        order_id="web-period-test",
        amount_paise=9900,
        currency="INR",
        days=30,
        status="success",
        granted_from=now - timedelta(days=1),
        granted_until=now + timedelta(days=29),
        paid_at=now,
    )
    db_session.add_all(
        [
            payment,
            Subscription(
                owner_id=user.id, plan="plus", source="web", active_until=payment.granted_until
            ),
        ]
    )
    db_session.flush()
    ai.responses = [{"answer": "A share of 100.", "confident": True}]
    assert ask(client).status_code == 200
    status = client.get("/api/v1/me/plus").json()
    assert (
        status["ai_allowance_period"],
        status["ai_used_this_month"],
        status["ai_monthly_allowance"],
    ) == ("purchase", 1, 300)
    db_session.add_all(
        [AIAllowanceAction(owner_id=user.id, payment_id=payment.id) for _ in range(299)]
    )
    db_session.commit()
    assert ask(client).status_code == 429
    assert len(ai.calls) == 1


def test_web_allowance_does_not_reset_at_calendar_month(
    settings: Settings, db_session: Session, user: User
) -> None:
    start = datetime(2026, 1, 25, tzinfo=UTC)
    end = start + timedelta(days=30)
    payment = WebPayment(
        owner_id=user.id,
        provider="razorpay",
        environment="staging",
        order_id="cross-month-test",
        amount_paise=9900,
        currency="INR",
        days=30,
        status="success",
        granted_from=start,
        granted_until=end,
        paid_at=start,
    )
    db_session.add_all([payment, Subscription(owner_id=user.id, source="web", active_until=end)])
    db_session.flush()
    db_session.add(AIAllowanceAction(owner_id=user.id, payment_id=payment.id))
    db_session.flush()
    plus = PlusService(db_session, user.id, settings, now=lambda: datetime(2026, 2, 2, tzinfo=UTC))
    status = plus.status()
    assert status.ai_used_this_month == 1
    assert status.period_resets_at == end


def test_queued_purchase_gets_a_fresh_allowance_when_its_period_starts(
    settings: Settings, db_session: Session, user: User
) -> None:
    start = datetime(2026, 1, 25, tzinfo=UTC)
    boundary = start + timedelta(days=30)
    end = boundary + timedelta(days=30)
    first = WebPayment(
        owner_id=user.id,
        provider="razorpay",
        environment="staging",
        order_id="first-period",
        amount_paise=9900,
        days=30,
        status="success",
        granted_from=start,
        granted_until=boundary,
        paid_at=start,
    )
    second = WebPayment(
        owner_id=user.id,
        provider="razorpay",
        environment="staging",
        order_id="second-period",
        amount_paise=9900,
        days=30,
        status="success",
        granted_from=boundary,
        granted_until=end,
        paid_at=start,
    )
    db_session.add_all(
        [first, second, Subscription(owner_id=user.id, source="web", active_until=end)]
    )
    db_session.flush()
    db_session.add(AIAllowanceAction(owner_id=user.id, payment_id=first.id))
    db_session.flush()
    before = PlusService(db_session, user.id, settings, now=lambda: boundary - timedelta(seconds=1))
    after = PlusService(db_session, user.id, settings, now=lambda: boundary)
    assert (before.status().ai_used_this_month, before.status().period_resets_at) == (1, boundary)
    assert (after.status().ai_used_this_month, after.status().period_resets_at) == (0, end)


def test_refunding_active_purchase_moves_next_period_forward(
    settings: Settings, db_session: Session, user: User
) -> None:
    now = datetime(2026, 2, 1, tzinfo=UTC)
    first = WebPayment(
        owner_id=user.id,
        provider="razorpay",
        environment="staging",
        order_id="refund-first",
        amount_paise=9900,
        days=30,
        status="success",
        granted_from=now - timedelta(days=10),
        granted_until=now + timedelta(days=20),
        paid_at=now - timedelta(days=10),
    )
    second = WebPayment(
        owner_id=user.id,
        provider="razorpay",
        environment="staging",
        order_id="refund-second",
        amount_paise=9900,
        days=30,
        status="success",
        granted_from=now + timedelta(days=20),
        granted_until=now + timedelta(days=50),
        paid_at=now,
    )
    db_session.add_all(
        [
            first,
            second,
            Subscription(owner_id=user.id, source="web", active_until=second.granted_until),
        ]
    )
    db_session.flush()
    take_back(db_session, first, now)
    db_session.flush()
    status = PlusService(db_session, user.id, settings, now=lambda: now).status()
    assert first.status == "refunded"
    assert second.granted_from == now
    assert status.period_resets_at == now + timedelta(days=30)
    assert status.ai_allowance_period == "purchase"


def test_last_web_action_is_reserved_only_once_under_concurrency(
    settings: Settings, db_engine: Any
) -> None:
    now = datetime.now(UTC)
    with Session(db_engine, expire_on_commit=False) as session:
        user = make_user(session, f"quota-race-{now.timestamp()}@example.com")
        payment = WebPayment(
            owner_id=user.id,
            provider="razorpay",
            environment="staging",
            order_id=f"race-{user.id}",
            amount_paise=9900,
            days=30,
            status="success",
            granted_from=now - timedelta(days=1),
            granted_until=now + timedelta(days=29),
            paid_at=now,
        )
        session.add_all(
            [
                payment,
                Subscription(owner_id=user.id, source="web", active_until=payment.granted_until),
            ]
        )
        session.flush()
        session.add_all(
            [AIAllowanceAction(owner_id=user.id, payment_id=payment.id) for _ in range(299)]
        )
        session.commit()
        owner_id = user.id

    def attempt() -> str:
        with Session(db_engine, expire_on_commit=False) as session:
            plus = PlusService(
                session, owner_id, settings.model_copy(update={"plus_required_for_ai": True})
            )
            try:
                plus.reserve_action()
                return "reserved"
            except AIAllowanceUsedError:
                session.rollback()
                return "refused"

    try:
        with ThreadPoolExecutor(max_workers=2) as pool:
            results = list(pool.map(lambda _: attempt(), range(2)))
        assert sorted(results) == ["refused", "reserved"]
    finally:
        with Session(db_engine) as session:
            session.execute(delete(User).where(User.id == owner_id))
            session.commit()


def test_ai_requests_need_plus_and_stop_at_the_allowance(
    gated: tuple[TestClient, FakeAIProvider], db_session: Session, user: User
) -> None:
    client, ai = gated
    status = client.get("/api/v1/ai/status").json()
    assert (status["requires_plus"], status["plus_active"]) == (True, False)

    refused = ask(client)
    assert refused.status_code == 403
    assert refused.json()["error"]["code"] == "plus_required"
    assert ai.calls == []  # nothing reaches the provider

    now = datetime.now(UTC)
    db_session.add(
        Subscription(
            owner_id=user.id, plan="plus", source="operator", active_until=now + timedelta(days=30)
        )
    )
    db_session.flush()
    ai.responses = [{"answer": "A share of 100.", "confident": True}] * 3
    for _ in range(3):
        assert ask(client).status_code == 200
    status = client.get("/api/v1/ai/status").json()
    assert (status["plus_active"], status["ai_left_this_month"]) == (True, 0)

    used_up = ask(client)
    assert used_up.status_code == 429
    assert used_up.json()["error"]["code"] == "ai_allowance_used"
    reset = month_bounds(datetime.now(UTC))[1]
    assert 0 < int(used_up.headers["Retry-After"]) <= (reset - now).total_seconds() + 5
    assert len(ai.calls) == 3


def test_an_expired_subscription_is_refused(
    gated: tuple[TestClient, FakeAIProvider], db_session: Session, user: User
) -> None:
    client, _ = gated
    db_session.add(
        Subscription(
            owner_id=user.id,
            plan="plus",
            source="operator",
            active_until=datetime.now(UTC) - timedelta(minutes=1),
        )
    )
    db_session.flush()
    assert ask(client).json()["error"]["code"] == "plus_required"


def test_plus_cannot_be_switched_off_outside_development() -> None:
    with pytest.raises(ValueError, match="PLUS_REQUIRED_FOR_AI"):
        Settings(
            _env_file=None,
            environment="staging",
            auth_secret="s" * 40,
            rate_limit_backend="postgres",
            email_backend="smtp",
            smtp_host="smtp.example.com",
            smtp_from="PrepLoop <no-reply@example.com>",
            plus_required_for_ai=False,
        )
