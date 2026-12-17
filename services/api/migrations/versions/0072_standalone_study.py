"""Allow privately imported documents and their questions to be studied without an exam."""

import sqlalchemy as sa
from alembic import op
from sqlalchemy.dialects.postgresql import JSONB

revision = "0072"
down_revision = "0071"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "repeat_decisions",
        sa.Column(
            "owner_id", sa.Uuid(), sa.ForeignKey("users.id", ondelete="CASCADE"), primary_key=True
        ),
        sa.Column(
            "first_id",
            sa.Uuid(),
            sa.ForeignKey("questions.id", ondelete="CASCADE"),
            primary_key=True,
        ),
        sa.Column(
            "second_id",
            sa.Uuid(),
            sa.ForeignKey("questions.id", ondelete="CASCADE"),
            primary_key=True,
        ),
        sa.Column("fingerprint", sa.String(64), nullable=False),
        sa.Column("same_method", sa.Boolean(), nullable=False),
    )
    op.add_column(
        "document_pages", sa.Column("regions", JSONB(), nullable=False, server_default="[]")
    )
    op.add_column("documents", sa.Column("collection", sa.String(100)))
    for table in ("documents", "questions"):
        op.alter_column(table, "exam_code", nullable=True)


def downgrade() -> None:
    # PostgreSQL refuses this transaction if any standalone items still exist. An
    # operator must assign them to real exams first. Never discard or relabel study data.
    for table in ("questions", "documents"):
        op.alter_column(table, "exam_code", nullable=False)
    op.drop_column("document_pages", "regions")
    op.drop_column("documents", "collection")
    op.drop_table("repeat_decisions")
