"""PrepLoop Plus: whether an account is subscribed and how much of its monthly AI allowance it
has used. The server decides; the app only shows it. Test subscriptions exist only while
`plus_test_mode` is on (development); Google Play purchases are in billing_service.py."""

import uuid
from collections.abc import Callable
from datetime import UTC, datetime, timedelta

from sqlalchemy import func, select
from sqlalchemy.orm import Session

from app.core.config import Settings
from app.domain.errors import AIAllowanceUsedError, ConflictError, PlusRequiredError
from app.models.ai import AIGeneration
from app.models.plus import AIAllowanceAction, Subscription, WebPayment
from app.models.user import User
from app.schemas.plus import PlusStatus, WebOffer

# AI requests that count against the allowance (failed and invalid ones don't).
COUNTED_OUTCOMES = ("ok", "partial")
WEB_ACTION_ALLOWANCE = 300


def month_bounds(now: datetime) -> tuple[datetime, datetime]:
    """Start of this calendar month and of the next one, in UTC."""
    start = now.astimezone(UTC).replace(day=1, hour=0, minute=0, second=0, microsecond=0)
    following = (start + timedelta(days=32)).replace(day=1)
    return start, following


def active_subscription(
    session: Session, owner_id: uuid.UUID, now: datetime
) -> Subscription | None:
    sub = session.get(Subscription, owner_id)
    return sub if sub is not None and sub.active_until > now else None


class PlusService:
    def __init__(
        self,
        session: Session,
        owner_id: uuid.UUID,
        settings: Settings,
        now: Callable[[], datetime] | None = None,
        *,
        play_account_id: str | None = None,
        web_offer: WebOffer | None = None,
    ) -> None:
        self._session = session
        self._owner_id = owner_id
        self._settings = settings
        self._now = now or (lambda: datetime.now(UTC))
        # Set when Google Play purchases are available (see BillingService.play_account_id).
        self._play_account_id = play_account_id
        self._web_offer = web_offer

    def status(self) -> PlusStatus:
        now = self._now()
        start, following = month_bounds(now)
        used = self._session.scalar(
            select(func.count(AIGeneration.id)).where(
                AIGeneration.owner_id == self._owner_id,
                AIGeneration.created_at >= start,
                AIGeneration.outcome.in_(COUNTED_OUTCOMES),
            )
        )
        sub = active_subscription(self._session, self._owner_id, now)
        payment = self._web_period(now) if sub is not None and sub.source == "web" else None
        allowance = self._settings.plus_ai_monthly_allowance
        if payment is not None and payment.granted_until is not None:
            used = self._session.scalar(
                select(func.count(AIAllowanceAction.id)).where(
                    AIAllowanceAction.payment_id == payment.id
                )
            )
            allowance = WEB_ACTION_ALLOWANCE
            following = payment.granted_until
        return PlusStatus(
            active=sub is not None,
            source=sub.source if sub else None,
            active_until=sub.active_until if sub else None,
            ai_used_this_month=used or 0,
            ai_monthly_allowance=allowance,
            period_resets_at=following,
            ai_allowance_period="purchase" if payment is not None else "month",
            test_mode=self._settings.plus_test_mode,
            purchases_available=self._play_account_id is not None,
            play_product_ids=list(self._settings.play_subscription_ids)
            if self._play_account_id
            else [],
            play_account_id=self._play_account_id,
            web_offer=self._web_offer,
        )

    def check_ai_allowed(self) -> None:
        """Raises unless the account may make another AI request: an active subscription with
        allowance left this month. Does nothing when the server doesn't require Plus."""
        if not self._settings.plus_required_for_ai:
            return
        status = self.status()
        if not status.active:
            raise PlusRequiredError("AI features are part of PrepLoop Plus.")
        own_reservation = bool(self._session.info.get("ai_allowance_action"))
        if status.ai_used_this_month - int(own_reservation) >= status.ai_monthly_allowance:
            wait = int((status.period_resets_at - self._now()).total_seconds())
            raise AIAllowanceUsedError(
                "Your AI requests for this access period are used up.",
                retry_after_seconds=max(wait, 1),
            )

    def _web_period(self, now: datetime) -> WebPayment | None:
        return self._session.scalar(
            select(WebPayment)
            .where(
                WebPayment.owner_id == self._owner_id,
                WebPayment.status == "success",
                WebPayment.granted_from <= now,
                WebPayment.granted_until > now,
            )
            .order_by(WebPayment.granted_from.desc())
            .limit(1)
        )

    def reserve_action(self) -> uuid.UUID | None:
        """Serialize reservations per learner; provider calls inside the action share one slot."""
        if not self._settings.plus_required_for_ai:
            return None
        self._session.execute(select(User.id).where(User.id == self._owner_id).with_for_update())
        self.check_ai_allowed()
        now = self._now()
        sub = active_subscription(self._session, self._owner_id, now)
        payment = self._web_period(now) if sub is not None and sub.source == "web" else None
        if payment is None:
            self._session.commit()
            return None
        action = AIAllowanceAction(owner_id=self._owner_id, payment_id=payment.id)
        self._session.add(action)
        self._session.flush()
        action_id = action.id
        self._session.commit()
        self._session.info["ai_allowance_action"] = action_id
        return action_id

    def release_action(self, action_id: uuid.UUID | None) -> None:
        self._session.info.pop("ai_allowance_action", None)
        if action_id is not None:
            self._session.rollback()
            action = self._session.get(AIAllowanceAction, action_id)
            if action is not None:
                self._session.delete(action)
                self._session.commit()

    def start_test(self, days: int) -> PlusStatus:
        if not self._settings.plus_test_mode:
            raise ConflictError(
                "plus_test_disabled", "Test subscriptions are not available on this server."
            )
        now = self._now()
        sub = self._session.get(Subscription, self._owner_id)
        if sub is not None and sub.source != "test" and sub.active_until > now:
            raise ConflictError("plus_active", "This account already has PrepLoop Plus.")
        if sub is None:
            sub = Subscription(owner_id=self._owner_id, plan="plus", source="test")
            self._session.add(sub)
        sub.source = "test"
        sub.active_until = now + timedelta(days=days)
        sub.note = None
        self._session.commit()
        return self.status()

    def end_test(self) -> PlusStatus:
        sub = self._session.get(Subscription, self._owner_id)
        if sub is not None and sub.source == "test":
            self._session.delete(sub)
            self._session.commit()
        return self.status()
