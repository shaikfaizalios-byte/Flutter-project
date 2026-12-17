"""Matching a separate answer-key file to a paper's questions. Pure.

A key only fills in what is missing. An answer already on a question stays, whoever gave it: if
the key says something else the question is flagged for a person. Questions numbered again in
each section can't be matched by number, so nothing is applied then.
"""

import uuid
from collections import defaultdict
from collections.abc import Iterable, Mapping, Sequence
from dataclasses import dataclass, field

from app.domain.segmentation import option_position


@dataclass(frozen=True, slots=True)
class KeyQuestion:
    id: uuid.UUID
    number: int
    answer_position: int | None
    option_count: int
    section: str | None = None


@dataclass(slots=True)
class KeyPlan:
    apply: dict[uuid.UUID, int] = field(default_factory=dict)
    conflicts: dict[uuid.UUID, str] = field(default_factory=dict)
    agreed: int = 0  # the question already had the same answer
    unmatched: list[int] = field(default_factory=list)  # key numbers with no such question
    ambiguous: bool = False  # numbers repeat in the paper: nothing could be matched


def plan_key(
    questions: Sequence[KeyQuestion],
    entries: Iterable[tuple[int, str]],
    scoped: Mapping[str, list[tuple[int, str]]] | None = None,
) -> KeyPlan:
    plan = KeyPlan()
    matched: dict[KeyQuestion, set[int]] = defaultdict(set)
    unmatched: set[int] = set()
    key_groups = [(None, list(entries)), *(scoped or {}).items()]
    for section, pairs in key_groups:
        if not pairs:
            continue
        targets = [
            q for q in questions if section is None or (q.section or "").casefold() == section
        ]
        by_number = {q.number: q for q in targets}
        if len(by_number) != len(targets):
            plan.ambiguous = True
            continue
        for number, label in pairs:
            if number in by_number:
                matched[by_number[number]].add(option_position(label))
            else:
                unmatched.add(number)
    plan.unmatched = sorted(unmatched)
    for question, positions in matched.items():
        if len(positions) > 1:
            plan.conflicts[question.id] = f"The key gives several answers: {sorted(positions)}"
            continue
        position = next(iter(positions))
        if position > question.option_count:
            plan.conflicts[question.id] = f"The key's answer {position} isn't one of the options"
        elif question.answer_position is None:
            plan.apply[question.id] = position
        elif question.answer_position == position:
            plan.agreed += 1
        else:
            plan.conflicts[question.id] = (
                f"Answer {question.answer_position} is set, but the key says {position}"
            )
    return plan
