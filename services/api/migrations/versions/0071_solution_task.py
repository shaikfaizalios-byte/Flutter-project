"""solution task

AI can write an on-demand step-by-step solution for a verified question with an answer
(nothing stored; the app labels it as unchecked AI). The new AI task 'solution' joins the
allowed `ai_generations.task` values.

Revision ID: 0071
Revises: 0070
"""

from collections.abc import Sequence

from alembic import op

revision: str = "0071"
down_revision: str | None = "0070"
branch_labels: str | Sequence[str] | None = None
depends_on: str | Sequence[str] | None = None

TASKS = (
    "'explanation', 'questions', 'topic', 'taxonomy', 'quick_answer', "
    "'rag_answer', 'paper_read', 'topic_lesson', 'topic_quiz', 'answer_check', "
    "'study_topics', 'paper_summary', 'ladder_search', 'ladder_question', "
    "'ladder_solve', 'written_question', 'written_mark', 'written_read', "
    "'concept_hint', 'current_affairs', 'pattern'"
)


def upgrade() -> None:
    op.drop_constraint(op.f("ck_ai_generations_task_valid"), "ai_generations", type_="check")
    op.create_check_constraint(
        op.f("ck_ai_generations_task_valid"),
        "ai_generations",
        f"task IN ({TASKS}, 'solution')",
    )


def downgrade() -> None:
    op.execute("DELETE FROM ai_generations WHERE task = 'solution'")
    op.drop_constraint(op.f("ck_ai_generations_task_valid"), "ai_generations", type_="check")
    op.create_check_constraint(
        op.f("ck_ai_generations_task_valid"), "ai_generations", f"task IN ({TASKS})"
    )
