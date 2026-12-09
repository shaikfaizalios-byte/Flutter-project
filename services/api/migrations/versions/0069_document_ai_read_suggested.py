"""ai read suggestion

When the rules leave a paper unreadable (no questions, or many questions with boundary,
unreadable-text or flagged-page issues), the document is marked so the app offers "Read
with AI" on the review screen. It is only a hint: nothing is read or sent until the learner
starts the reading.

Revision ID: 0069
Revises: 0068
"""

from collections.abc import Sequence

import sqlalchemy as sa
from alembic import op

revision: str = "0069"
down_revision: str | None = "0068"
branch_labels: str | Sequence[str] | None = None
depends_on: str | Sequence[str] | None = None


def upgrade() -> None:
    op.add_column(
        "documents",
        sa.Column(
            "ai_read_suggested",
            sa.Boolean(),
            nullable=False,
            server_default=sa.text("false"),
        ),
    )


def downgrade() -> None:
    op.drop_column("documents", "ai_read_suggested")
