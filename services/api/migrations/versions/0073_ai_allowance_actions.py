"""Track learner actions against each purchased web access period."""

import sqlalchemy as sa
from alembic import op

revision = "0073"
down_revision = "0072"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "ai_allowance_actions",
        sa.Column("id", sa.Uuid(), primary_key=True),
        sa.Column(
            "owner_id", sa.Uuid(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False
        ),
        sa.Column(
            "payment_id",
            sa.Uuid(),
            sa.ForeignKey("web_payments.id", ondelete="CASCADE"),
            nullable=False,
        ),
        sa.Column(
            "created_at", sa.DateTime(timezone=True), nullable=False, server_default=sa.func.now()
        ),
    )
    op.create_index("ix_ai_allowance_actions_owner_id", "ai_allowance_actions", ["owner_id"])
    op.create_index("ix_ai_allowance_actions_payment", "ai_allowance_actions", ["payment_id"])
    op.add_column("documents", sa.Column("ai_read_allowance_action_id", sa.Uuid(), nullable=True))
    op.create_foreign_key(
        "fk_documents_ai_read_allowance_action_id_ai_allowance_actions",
        "documents",
        "ai_allowance_actions",
        ["ai_read_allowance_action_id"],
        ["id"],
        ondelete="SET NULL",
    )


def downgrade() -> None:
    op.drop_constraint(
        "fk_documents_ai_read_allowance_action_id_ai_allowance_actions",
        "documents",
        type_="foreignkey",
    )
    op.drop_column("documents", "ai_read_allowance_action_id")
    op.drop_table("ai_allowance_actions")
