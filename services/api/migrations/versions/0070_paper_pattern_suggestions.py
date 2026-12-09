"""paper pattern suggestions

AI can suggest a question's type (pattern) from its topic's own list, mirroring paper
topic suggestions. `pattern_suggested_by` records who suggested it (keywords or ai), so
questions the AI found nothing for are not sent again. The new AI task 'pattern' joins the
allowed `ai_generations.task` values.

Revision ID: 0070
Revises: 0069
"""

from collections.abc import Sequence

import sqlalchemy as sa
from alembic import op

revision: str = "0070"
down_revision: str | None = "0069"
branch_labels: str | Sequence[str] | None = None
depends_on: str | Sequence[str] | None = None

TASKS = (
    "'explanation', 'questions', 'topic', 'taxonomy', 'quick_answer', "
    "'rag_answer', 'paper_read', 'topic_lesson', 'topic_quiz', 'answer_check', "
    "'study_topics', 'paper_summary', 'ladder_search', 'ladder_question', "
    "'ladder_solve', 'written_question', 'written_mark', 'written_read', "
    "'concept_hint', 'current_affairs'"
)


def upgrade() -> None:
    op.add_column(
        "questions", sa.Column("pattern_suggested_by", sa.String(length=8), nullable=True)
    )
    op.create_check_constraint(
        op.f("ck_questions_pattern_suggested_by_valid"),
        "questions",
        "pattern_suggested_by IS NULL OR pattern_suggested_by IN ('keywords', 'ai')",
    )
    op.drop_constraint(op.f("ck_ai_generations_task_valid"), "ai_generations", type_="check")
    op.create_check_constraint(
        op.f("ck_ai_generations_task_valid"),
        "ai_generations",
        f"task IN ({TASKS}, 'pattern')",
    )


def downgrade() -> None:
    op.execute("DELETE FROM ai_generations WHERE task = 'pattern'")
    op.drop_constraint(op.f("ck_ai_generations_task_valid"), "ai_generations", type_="check")
    op.create_check_constraint(
        op.f("ck_ai_generations_task_valid"), "ai_generations", f"task IN ({TASKS})"
    )
    op.drop_constraint(op.f("ck_questions_pattern_suggested_by_valid"), "questions", type_="check")
    op.drop_column("questions", "pattern_suggested_by")
