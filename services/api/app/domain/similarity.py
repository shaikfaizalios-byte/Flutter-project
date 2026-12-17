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

Every member must match every other member. Only groups that span at least two different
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
from collections.abc import Collection, Hashable, Sequence
from dataclasses import dataclass

THRESHOLD = 0.8
CHAR_GRAMS = 4
CHAR_THRESHOLD = 0.9
MIN_TOKENS = 4  # very short stems ("Select the odd one.") say too little to compare
_NUMBER = re.compile(r"\d+(?:[.,]\d+)*")
# Capitalised runs ("Ravi", "Delhi"): a second comparison pass masks them, so the same model
# with different names still groups.
_CAPITALISED = re.compile(r"\b[A-Z][a-z]{1,}\b")

# Compare task-bearing words before masking names and quantities.
_TASK_WORDS = re.compile(
    r"\b(?:not|except|least|greatest|minimum|maximum|true|false|incorrect|correct|"
    r"marked price|selling price|cost price|original price|final price)\b"
    r"|नहीं|न्यूनतम|अधिकतम|असत्य|सत्य|गलत|सही"
)
_CHANGE = re.compile(
    r"\b(?:ris(?:es|e)|falls?|increas(?:e|es|ed)|decreas(?:e|es|ed)|drops?|grows?)\b"
)
_INTERCHANGE = re.compile(r"\b(?:interchang\w*|swap\w*|exchang\w*)\b", re.IGNORECASE)
_SIGN = re.compile(r"\b(?:signs?|symbols?|operators?)\b", re.IGNORECASE)
_NUMBER_WORD = re.compile(r"\b(?:numbers?|digits?)\b", re.IGNORECASE)
_PERCENT = re.compile(r"\d+(?:\.\d+)?\s*(?:%|per\s*cent|प्रतिशत)")
_REQUESTED_QUANTITY = re.compile(
    r"\b(?:find|calculate|compute|determine|estimate|what is)\s+(?:the\s+)?"
    r"(?:(?:average|total|arithmetic|electric)\s+)?"
    r"(mean|median|mode|area|perimeter|circumference|diameter|radius|volume|mass|density|"
    r"resistance|current|voltage|speed|distance|time|probability|acceleration)\b",
    re.IGNORECASE,
)
_UNIT = re.compile(r"\d\s*(mm|cm|km|m|mg|kg|g|ml|litres?|liters?|seconds?|minutes?|hours?)\b")
# Compare operations in expressions, leaving ordinary hyphenated words alone.
_OPERATOR = re.compile(r"[+\u00d7÷=<>≤≥±]|(?<=\d)\s*[-\u2212*/](?=\s*\d)")


def method_hint(stem: str) -> str | None:
    text = " ".join(unicodedata.normalize("NFKC", stem).casefold().split())
    if (
        len(_PERCENT.findall(text)) == 2
        and (
            (
                len(_CHANGE.findall(text)) >= 2
                and re.search(
                    r"\b(?:net|overall|combined|total)\s+(?:percentage\s+|percent\s+)?change\b",
                    text,
                )
            )
            or (
                len(re.findall(r"बढ़|बढ़|घट|वृद्धि|कमी", text)) >= 2
                and re.search(r"(?:कुल|समग्र|शुद्ध)\s+(?:प्रतिशत\s+)?(?:परिवर्तन|बदलाव)", text)
            )
        )
        and not _TASK_WORDS.search(text)
    ):
        return "successive_percent"
    if (
        re.search(r"\b(?:infer|inferred|inference)\b", text)
        and re.search(
            r"\b(?:author|writer)(?:['\u2019]s)?\s+(?:stance|position|attitude|viewpoint)\b", text
        )
        and not _TASK_WORDS.search(text)
    ):
        return "author_stance"
    return None


def group_evidence(stems: Sequence[str]) -> str:
    forms = {" ".join(unicodedata.normalize("NFC", s).split()) for s in stems}
    if len(forms) == 1:
        return "same_stem"
    methods = {method_hint(s) for s in stems}
    if len(methods) == 1:
        return methods.pop() or "wording"
    return "wording"


@dataclass(frozen=True, slots=True)
class StemItem:
    id: Hashable
    paper_id: Hashable
    block: Hashable  # only items in the same block are compared (e.g. topic or subject)
    stem: str
    answer_format: str | None = None
    passage_based: bool | None = None


def normalise(stem: str, *, mask_numbers: bool = True, mask_names: bool = False) -> list[str]:
    text = unicodedata.normalize("NFKC", stem)
    if mask_names:
        text = _CAPITALISED.sub("#", text)
    if mask_numbers:
        text = _NUMBER.sub(" # ", text)
    # Python's word-character regex splits Indic words at each dependent vowel sign.
    # Keep those combining marks with the letters they qualify.
    return "".join(
        ch if ch.isalnum() or ch == "#" or unicodedata.category(ch).startswith("M") else " "
        for ch in text.casefold()
    ).split()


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
    return dot / (norm_a * norm_b) if norm_a and norm_b else 0.0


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


def similar_groups(
    items: Sequence[StemItem],
    threshold: float = THRESHOLD,
    *,
    rejected: Collection[frozenset[Hashable]] = (),
) -> list[list[Hashable]]:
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

    methods = [method_hint(item.stem) for item in items]
    interchange = [
        (bool(_SIGN.search(item.stem)), bool(_NUMBER_WORD.search(item.stem)))
        if _INTERCHANGE.search(item.stem)
        else None
        for item in items
    ]
    tasks = [set(_TASK_WORDS.findall(item.stem.casefold())) for item in items]
    # The same quantity can be given in one problem and requested in another.
    # Anchor this signal to the command, rather than tagging every noun in the problem.
    requested = [
        tuple(target.casefold() for target in _REQUESTED_QUANTITY.findall(item.stem))
        for item in items
    ]
    units = [set(_UNIT.findall(item.stem.casefold())) for item in items]
    operators = [
        {op.strip().replace("\u2212", "-") for op in _OPERATOR.findall(item.stem)} for item in items
    ]
    by_block: dict[Hashable, list[int]] = {}
    for position, entry in enumerate(word_vectors):
        i = entry[0]
        block = ("method", methods[i]) if methods[i] else ("taxonomy", items[i].block)
        by_block.setdefault(block, []).append(position)

    def matches(p: int, q: int) -> bool:
        i, j = word_vectors[p][0], word_vectors[q][0]
        if rejected and frozenset((items[i].id, items[j].id)) in rejected:
            return False
        if (
            tasks[i] != tasks[j]
            or interchange[i] != interchange[j]
            or (requested[i] and requested[j] and requested[i] != requested[j])
            or units[i] != units[j]
            or operators[i] != operators[j]
            or items[i].answer_format != items[j].answer_format
            or items[i].passage_based != items[j].passage_based
        ):
            return False
        if methods[i] and methods[i] == methods[j]:
            return True
        for vectors, cutoff in (
            (word_vectors, threshold),
            (name_vectors, threshold),
            (char_vectors, CHAR_THRESHOLD),
        ):
            _, a, na = vectors[p]
            _, b, nb = vectors[q]
            if _cosine(a, b, na, nb) >= cutoff:
                return True
        return False

    result = []
    for positions in by_block.values():
        clusters: list[list[int]] = []
        for p in positions:
            for cluster in clusters:
                if all(matches(p, q) for q in cluster):
                    cluster.append(p)
                    break
            else:
                clusters.append([p])
        for cluster in clusters:
            members = [word_vectors[p][0] for p in cluster]
            if len({items[m].paper_id for m in members}) >= 2:
                result.append(members)
    result.sort(key=lambda g: (-len({items[m].paper_id for m in g}), -len(g), g[0]))
    return [[items[m].id for m in group] for group in result]
