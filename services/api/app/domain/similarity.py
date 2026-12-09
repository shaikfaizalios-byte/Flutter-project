"""Grouping questions that are worded alike across papers ("the same model, new numbers").

Pure and deterministic. Stems are compared after normalisation: case and Unicode folded,
numbers replaced by one placeholder (so "20% of 150" and "25% of 300" read the same), and
punctuation dropped. A pair is linked when at least one of three measures agrees:

* the word cosine (unigram + bigram counts) is at or above ``THRESHOLD``;
* the same measure with capitalised words (English proper nouns: names, places) masked is
  at or above ``THRESHOLD`` -- the same model with different names. Hindi names have no
  case and are not masked;
* the cosine of character ``CHAR_GRAMS``-grams over the masked tokens is at or above
  ``CHAR_THRESHOLD`` -- OCR misspellings and words run together break the word measure but
  barely change the character one.

Linked questions form a group (union-find). Only groups that span at least two different
papers are reported. Options are ignored: they change from paper to paper even when the
question type is the same.

These groups are *suggestions* of repetition based on wording. They are shown apart from the
reviewed topic/pattern counts and never change any question.
"""

import itertools
import math
import re
import unicodedata
from collections import Counter
from collections.abc import Hashable, Sequence
from dataclasses import dataclass

THRESHOLD = 0.8
CHAR_GRAMS = 4
CHAR_THRESHOLD = 0.9
MIN_TOKENS = 4  # very short stems ("Select the odd one.") say too little to compare
_NUMBER = re.compile(r"\d+(?:[.,]\d+)*")
_TOKEN = re.compile(r"[^\W_]+|#")
# Capitalised runs ("Ravi", "Delhi"): a second comparison pass masks them, so the same model
# with different names still groups.
_CAPITALISED = re.compile(r"\b[A-Z][a-z]{1,}\b")


@dataclass(frozen=True, slots=True)
class StemItem:
    id: Hashable
    paper_id: Hashable
    block: Hashable  # only items in the same block are compared (e.g. topic or subject)
    stem: str


def normalise(stem: str, *, mask_numbers: bool = True, mask_names: bool = False) -> list[str]:
    text = unicodedata.normalize("NFKC", stem)
    if mask_names:
        text = _CAPITALISED.sub("#", text)
    if mask_numbers:
        text = _NUMBER.sub(" # ", text)
    return _TOKEN.findall(text.casefold())


def _vector(tokens: list[str]) -> Counter[str]:
    grams = Counter(tokens)
    grams.update(f"{a} {b}" for a, b in itertools.pairwise(tokens))
    return grams


def _char_vector(tokens: list[str]) -> Counter[str]:
    """Character CHAR_GRAMS-grams of the tokens run together: robust to OCR misspellings."""
    text = "".join(tokens)
    return Counter(text[i : i + CHAR_GRAMS] for i in range(len(text) - CHAR_GRAMS + 1))


def _cosine(a: Counter[str], b: Counter[str], norm_a: float, norm_b: float) -> float:
    if len(a) > len(b):
        a, b = b, a
    dot = sum(count * b[gram] for gram, count in a.items() if gram in b)
    return dot / (norm_a * norm_b)


def stem_similarity(
    a: str, b: str, *, mask_numbers: bool = True, mask_names: bool = False
) -> float:
    """How alike two stems are (0-1), by the same measure as the groups below."""
    va, vb = (
        _vector(normalise(a, mask_numbers=mask_numbers, mask_names=mask_names)),
        _vector(normalise(b, mask_numbers=mask_numbers, mask_names=mask_names)),
    )
    if not va or not vb:
        return 0.0
    norm_a = math.sqrt(sum(c * c for c in va.values()))
    norm_b = math.sqrt(sum(c * c for c in vb.values()))
    return _cosine(va, vb, norm_a, norm_b)


def similar_groups(items: Sequence[StemItem], threshold: float = THRESHOLD) -> list[list[Hashable]]:
    """Groups of item ids (each group spans >= 2 papers), largest first, ids in input order."""
    word_vectors: list[tuple[int, Counter[str], float]] = []
    name_vectors: list[tuple[int, Counter[str], float]] = []
    char_vectors: list[tuple[int, Counter[str], float]] = []
    for index, item in enumerate(items):
        tokens = normalise(item.stem)
        if len(tokens) < MIN_TOKENS:
            continue
        masked = normalise(item.stem, mask_names=True)
        for target, value in (
            (word_vectors, _vector(tokens)),
            (name_vectors, _vector(masked)),
            (char_vectors, _char_vector(masked)),
        ):
            target.append((index, value, math.sqrt(sum(c * c for c in value.values()))))

    parent = list(range(len(items)))

    def find(i: int) -> int:
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    by_block: dict[Hashable, list[int]] = {}
    for position, entry in enumerate(word_vectors):
        by_block.setdefault(items[entry[0]].block, []).append(position)
    for positions in by_block.values():
        for x, p in enumerate(positions):
            for q in positions[x + 1 :]:
                i, j = word_vectors[p][0], word_vectors[q][0]
                if items[i].paper_id == items[j].paper_id:
                    continue  # repetition means across papers
                if (
                    _cosine(word_vectors[p][1], word_vectors[q][1], word_vectors[p][2], word_vectors[q][2])
                    >= threshold
                    or _cosine(name_vectors[p][1], name_vectors[q][1], name_vectors[p][2], name_vectors[q][2])
                    >= threshold
                    or _cosine(char_vectors[p][1], char_vectors[q][1], char_vectors[p][2], char_vectors[q][2])
                    >= CHAR_THRESHOLD
                ):
                    parent[find(i)] = find(j)

    groups: dict[int, list[int]] = {}
    for index, _, _ in word_vectors:
        groups.setdefault(find(index), []).append(index)
    result = [
        sorted(members)
        for members in groups.values()
        if len({items[m].paper_id for m in members}) >= 2
    ]
    result.sort(key=lambda g: (-len({items[m].paper_id for m in g}), -len(g), g[0]))
    return [[items[m].id for m in group] for group in result]
