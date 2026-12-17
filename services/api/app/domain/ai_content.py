"""Prompts, output schemas and validation for AI assistance (pure; no provider calls).

Prompt versions are stored with every AI item so a change in wording is traceable.
Generated content is validated before storage; anything invalid is rejected and counted,
never "repaired" silently.
"""

import re
import unicodedata
from collections.abc import Mapping, Sequence
from dataclasses import dataclass
from typing import Any, Literal

from app.domain.languages import LANGUAGES
from app.domain.untrusted import UNTRUSTED_RULE, material

PROMPT_VERSION = "p13"
MAX_GENERATED = 5

# How each content language is named in prompts (from the reference list).
LANGUAGE_NAMES = {code: lang.prompt_name for code, lang in LANGUAGES.items()}

SYSTEM = (
    "You help learners prepare for multiple-choice exams. You write original practice "
    "material only. Never claim or imply that anything you write is from an official or "
    "previous-year paper, and never invent exam patterns, cut-offs, marks or statistics. If "
    "you are not sure something is correct, say so in the explanation instead of guessing."
    + UNTRUSTED_RULE
)

EXPLANATION_SCHEMA: dict[str, Any] = {
    "type": "object",
    "properties": {
        "explanation": {"type": "string"},
        "confident": {"type": "boolean"},
    },
    "required": ["explanation", "confident"],
    "additionalProperties": False,
}

QUESTIONS_SCHEMA: dict[str, Any] = {
    "type": "object",
    "properties": {
        "questions": {
            "type": "array",
            "items": {
                "type": "object",
                "properties": {
                    "stem": {"type": "string"},
                    "options": {"type": "array", "items": {"type": "string"}},
                    "correct_option": {"type": "integer"},
                    "explanation": {"type": "string"},
                },
                "required": ["stem", "options", "correct_option", "explanation"],
                "additionalProperties": False,
            },
        }
    },
    "required": ["questions"],
    "additionalProperties": False,
}

TOPIC_SCHEMA: dict[str, Any] = {
    "type": "object",
    "properties": {"topic": {"anyOf": [{"type": "string"}, {"type": "null"}]}},
    "required": ["topic"],
    "additionalProperties": False,
}


# One answer per question number; topic is "Subject > Topic" copied from the list, or null.
PAPER_TOPICS_SCHEMA: dict[str, Any] = {
    "type": "object",
    "properties": {
        "answers": {
            "type": "array",
            "items": {
                "type": "object",
                "properties": {
                    "number": {"type": "integer"},
                    "topic": {"anyOf": [{"type": "string"}, {"type": "null"}]},
                },
                "required": ["number", "topic"],
                "additionalProperties": False,
            },
        }
    },
    "required": ["answers"],
    "additionalProperties": False,
}
TOPIC_SEPARATOR = " > "
PAPER_TOPICS_BATCH = 20  # questions per AI call
MAX_TOPIC_STEM = 600
MAX_TOPIC_OPTION = 120


@dataclass(frozen=True, slots=True)
class TopicQuestion:
    number: int  # position in this batch (1-based), not the paper's question number
    stem: str
    options: Sequence[str]
    subject: str | None  # set when the paper's section heading names it


def _fmt_options(options: list[str]) -> str:
    return "\n".join(f"({i}) {text}" for i, text in enumerate(options, start=1))


def explanation_prompt(
    *, stem: str, options: list[str], correct: int, subject: str | None, language: str
) -> str:
    question = material(f"{stem}\n\nOptions:\n{_fmt_options(options)}")
    return (
        f"Subject: {subject or 'not given'}\n"
        f"Question:\n{question}\n\n"
        f"The correct answer is option ({correct}).\n\n"
        f"Write the best explanation for this answer, in {LANGUAGE_NAMES[language]}, at most "
        "200 words, exactly as a learner preparing for an exam would want it: 1) name the "
        "concept or method in one line, 2) give the step-by-step working that leads to the "
        "answer, 3) say in one line why the correct option fits, 4) for each wrong option, one "
        "short line on why it fails (when the options allow), 5) end with a one-line recap of "
        "the answer. Keep the steps simple and skip nothing essential. Set confident to false "
        "if you think the given answer may be wrong or the question is unclear."
    )


def questions_from_question_prompt(
    *,
    stem: str,
    options: list[str],
    correct: int,
    subject: str | None,
    topic: str | None,
    language: str,
    count: int,
    option_count: int,
) -> str:
    example = material(f"{stem}\n{_fmt_options(options)}")
    return (
        f"Subject: {subject or 'not given'}. Topic: {topic or 'not given'}.\n"
        f"Example question (do not copy it):\n{example}\n"
        f"Answer: ({correct})\n\n"
        f"Write {count} new, different multiple-choice practice questions on the same "
        f"topic and level, in {LANGUAGE_NAMES[language]}. Each has exactly "
        f"{option_count} distinct options, exactly one correct option "
        "(correct_option is 1-based) and a short explanation."
    )


def questions_from_notes_prompt(
    *,
    title: str,
    notes: str,
    subject: str,
    topic: str,
    language: str,
    count: int,
    exam_name: str,
    option_count: int,
) -> str:
    own_notes = material(f"{title}\n\n{notes or '(no notes)'}")
    return (
        f"Subject: {subject}. Topic: {topic}.\n"
        f"The student's own notes (title first):\n{own_notes}\n\n"
        f"Write {count} multiple-choice practice questions that test this concept at the "
        f"level of {exam_name}, in {LANGUAGE_NAMES[language]}. Each has exactly "
        f"{option_count} distinct options, exactly one correct option "
        "(correct_option is 1-based) and a short explanation. If the notes contain a "
        "mistake, do not repeat it."
    )


def topic_prompt(*, stem: str, subject: str, topics: list[str]) -> str:
    listed = "\n".join(f"- {t}" for t in topics)
    return (
        f"Subject: {subject}\nQuestion:\n{material(stem)}\n\n"
        f"Choose the single best topic for this question from this list, copying the name "
        f"exactly:\n{listed}\n\nUse null if none fits."
    )


def paper_topics_prompt(
    questions: Sequence[TopicQuestion], topics: Sequence[str], exam_name: str = "a competitive"
) -> str:
    """``topics`` are "Subject > Topic" labels."""
    listed = "\n".join(f"- {t}" for t in topics)
    blocks = []
    for q in questions:
        options = " | ".join(o[:MAX_TOPIC_OPTION] for o in q.options)
        subject = f" (subject: {q.subject})" if q.subject else ""
        blocks.append(f"[{q.number}]{subject} {q.stem[:MAX_TOPIC_STEM]}\nOptions: {options}")
    return (
        f"These are questions from a {exam_name} exam paper. Some text may be incomplete "
        "where the "
        "paper had a figure or formula. For each question, choose the single best topic from "
        'this list, copying the label exactly ("Subject > Topic"). If a question names its '
        "subject, choose a topic of that subject. Use null when you are not sure or nothing "
        f"fits; a wrong topic is worse than none.\n\nTopics:\n{listed}\n\nQuestions:\n"
        + material("\n\n".join(blocks))
        + "\n\nAnswer once for every question number."
    )


# A draft topic list for an exam, from samples of the learner's own imported questions.
TAXONOMY_SCHEMA: dict[str, Any] = {
    "type": "object",
    "properties": {
        "subjects": {
            "type": "array",
            "items": {
                "type": "object",
                "properties": {
                    "name": {"type": "string"},
                    "topics": {
                        "type": "array",
                        "items": {
                            "type": "object",
                            "properties": {
                                "name": {"type": "string"},
                                "keywords": {"type": "array", "items": {"type": "string"}},
                            },
                            "required": ["name", "keywords"],
                            "additionalProperties": False,
                        },
                    },
                },
                "required": ["name", "topics"],
                "additionalProperties": False,
            },
        }
    },
    "required": ["subjects"],
    "additionalProperties": False,
}
TAXONOMY_SAMPLE = 60  # questions sent
TAXONOMY_STEM = 300  # characters per question
MAX_DRAFT_SUBJECTS = 10
MAX_DRAFT_TOPICS_PER_SUBJECT = 15
MAX_DRAFT_TOPICS = 60
MAX_DRAFT_KEYWORDS = 8


def taxonomy_prompt(exam_name: str, stems: Sequence[str], existing: Sequence[str]) -> str:
    """``existing`` are "Subject > Topic" labels the exam already has (not to repeat)."""
    listed = "\n".join(f"- {s[:TAXONOMY_STEM]}" for s in stems)
    have = "\n".join(f"- {t}" for t in existing) or "(none)"
    return (
        f"These are sample questions from {exam_name} papers a learner imported. Propose the "
        "subjects and topics a learner would use to organise questions like these, as a "
        'syllabus-style list. Use short, standard names (e.g. "Biology" > "Cell Biology"). '
        "For each topic give up to 8 keywords or short phrases that appear in such questions' "
        "wording, so questions can be matched to it. Only propose topics these questions "
        "actually cover; do not invent exam patterns, question counts or marking. "
        f"Do not repeat topics the exam already has.\n\nAlready has:\n{have}\n\n"
        f"Questions:\n{material(listed)}"
    )


@dataclass(frozen=True, slots=True)
class DraftTopic:
    subject: str
    name: str
    keywords: tuple[str, ...]


def _clean_name(value: object, longest: int) -> str | None:
    if not isinstance(value, str):
        return None
    text = " ".join(unicodedata.normalize("NFC", value).split())
    return text if 2 <= len(text) <= longest else None


def validate_taxonomy(data: dict[str, Any], existing: Sequence[str]) -> list[DraftTopic]:
    """Bounded, de-duplicated draft. Topics the exam already has are dropped, as is anything
    malformed; the learner edits the rest before anything is saved."""
    subjects = data.get("subjects")
    if not isinstance(subjects, list):
        return []
    have = {_norm(t) for t in existing}
    seen: set[str] = set()
    result: list[DraftTopic] = []
    for subject in subjects[:MAX_DRAFT_SUBJECTS]:
        if not isinstance(subject, dict):
            continue
        subject_name = _clean_name(subject.get("name"), 80)
        topics = subject.get("topics")
        if subject_name is None or not isinstance(topics, list):
            continue
        for topic in topics[:MAX_DRAFT_TOPICS_PER_SUBJECT]:
            if not isinstance(topic, dict):
                continue
            name = _clean_name(topic.get("name"), 80)
            if name is None:
                continue
            label = _norm(f"{subject_name}{TOPIC_SEPARATOR}{name}")
            if label in have or label in seen:
                continue
            seen.add(label)
            keywords: list[str] = []
            raw = topic.get("keywords")
            for keyword in raw if isinstance(raw, list) else []:
                clean = _clean_name(keyword, 40)
                if clean and _norm(clean) not in {_norm(k) for k in keywords}:
                    keywords.append(clean)
                if len(keywords) == MAX_DRAFT_KEYWORDS:
                    break
            result.append(DraftTopic(subject_name, name, tuple(keywords)))
            if len(result) == MAX_DRAFT_TOPICS:
                return result
    return result


# --- validation -----------------------------------------------------------------------

MAX_STEM = 2000
MAX_OPTION = 500
MAX_EXPLANATION = 3000
MIN_STEM = 10


def _norm(text: str) -> str:
    return " ".join(unicodedata.normalize("NFC", text).split()).casefold()


@dataclass(frozen=True, slots=True)
class GeneratedQuestion:
    stem: str
    options: list[str]
    correct_option: int
    explanation: str


def validate_generated(
    item: Any, *, option_count: int, avoid_stems: Sequence[str] = ()
) -> tuple[GeneratedQuestion | None, list[str]]:
    """Checks one generated question. Returns the cleaned question, or None with the
    reasons it was rejected (codes, safe to store and show)."""
    problems: list[str] = []
    if not isinstance(item, dict):
        return None, ["not_an_object"]
    stem = item.get("stem")
    options = item.get("options")
    correct = item.get("correct_option")
    explanation = item.get("explanation")

    if not isinstance(stem, str) or not (MIN_STEM <= len(stem.strip()) <= MAX_STEM):
        problems.append("bad_stem")
    if not isinstance(options, list) or len(options) != option_count:
        problems.append("wrong_option_count")
    elif not all(isinstance(o, str) and 0 < len(o.strip()) <= MAX_OPTION for o in options):
        problems.append("bad_option")
    elif len({_norm(o) for o in options}) != len(options):
        problems.append("duplicate_options")
    if (
        isinstance(correct, bool)
        or not isinstance(correct, int)
        or not 1 <= correct <= option_count
    ):
        problems.append("bad_answer")
    if not isinstance(explanation, str) or not (0 < len(explanation.strip()) <= MAX_EXPLANATION):
        problems.append("bad_explanation")
    if isinstance(stem, str) and _norm(stem) in {_norm(s) for s in avoid_stems}:
        problems.append("copied_source")
    if problems:
        return None, problems
    assert isinstance(stem, str) and isinstance(options, list)  # noqa: S101 - checked above
    assert isinstance(correct, int) and isinstance(explanation, str)  # noqa: S101
    clean = [unicodedata.normalize("NFC", o.strip()) for o in options]
    return (
        GeneratedQuestion(
            stem=unicodedata.normalize("NFC", stem.strip()),
            options=clean,
            correct_option=correct,
            explanation=unicodedata.normalize("NFC", explanation.strip()),
        ),
        [],
    )


def validate_explanation(data: dict[str, Any]) -> tuple[str | None, bool]:
    """Returns (explanation or None if unusable, whether the model was confident)."""
    text = data.get("explanation")
    confident = data.get("confident") is True
    if not isinstance(text, str) or not (0 < len(text.strip()) <= MAX_EXPLANATION):
        return None, confident
    return unicodedata.normalize("NFC", text.strip()), confident


def pick_paper_topics(
    data: dict[str, Any], numbers: Sequence[int], topics: Sequence[str]
) -> dict[int, str]:
    """number -> exact topic label, only for numbers asked about, answered exactly once, with
    a label from the list. Everything else is dropped (and counted by the caller)."""
    answers = data.get("answers")
    if not isinstance(answers, list):
        return {}
    by_key = {_norm(t): t for t in topics}
    wanted = set(numbers)
    seen: dict[int, int] = {}
    chosen: dict[int, str] = {}
    for answer in answers:
        if not isinstance(answer, dict):
            continue
        number, topic = answer.get("number"), answer.get("topic")
        if not isinstance(number, int) or isinstance(number, bool) or number not in wanted:
            continue
        seen[number] = seen.get(number, 0) + 1
        if isinstance(topic, str) and _norm(topic) in by_key:
            chosen[number] = by_key[_norm(topic)]
    return {n: t for n, t in chosen.items() if seen[n] == 1}


def pick_topic(data: dict[str, Any], topics: list[str]) -> str | None:
    """The chosen topic if it is exactly one of [topics] (case-insensitive), else None."""
    choice = data.get("topic")
    if not isinstance(choice, str):
        return None
    by_key = {_norm(t): t for t in topics}
    return by_key.get(_norm(choice))


# --- paper patterns (question types under each topic), mirrors paper topics ------------------

PAPER_PATTERNS_SCHEMA: dict[str, Any] = {
    "type": "object",
    "properties": {
        "answers": {
            "type": "array",
            "items": {
                "type": "object",
                "properties": {
                    "number": {"type": "integer"},
                    "pattern": {"anyOf": [{"type": "string"}, {"type": "null"}]},
                },
                "required": ["number", "pattern"],
                "additionalProperties": False,
            },
        }
    },
    "required": ["answers"],
    "additionalProperties": False,
}


@dataclass(frozen=True, slots=True)
class PatternQuestion:
    number: int  # position in this batch (1-based), not the paper's question number
    stem: str
    topic: str
    patterns: Sequence[str]  # the question's topic's own patterns; may be empty


def paper_patterns_prompt(
    items: Sequence[PatternQuestion], exam_name: str = "a competitive"
) -> str:
    """One block per question, with that question's topic and its topic's pattern names."""
    blocks = []
    for question in items:
        patterns = (
            "\n".join(f"- {p}" for p in question.patterns) or "(this topic has no named types yet)"
        )
        blocks.append(
            f"[{question.number}] Topic: {question.topic}\n"
            f"{question.stem[:MAX_TOPIC_STEM]}\nTypes:\n{patterns}"
        )
    return (
        f"These are questions from a {exam_name} exam paper, already grouped by topic. For "
        "each question, choose the single best question type (the kind of question it is, "
        "e.g. a mixture problem or a missing-number series) from ITS OWN list, copying the "
        "name exactly. Use null when you are not sure, nothing fits, or the question's list "
        "is empty; a wrong type is worse than none, and never invent a name that is not in "
        "the list.\n\nQuestions:\n"
        + material("\n\n".join(blocks))
        + "\n\nAnswer once for every question number."
    )


def pick_paper_patterns(
    data: dict[str, Any],
    numbers: Sequence[int],
    patterns_by_number: Mapping[int, Sequence[str]],
) -> dict[int, str]:
    """number -> exact pattern name, only for numbers asked about, answered exactly once, with
    a name from that question's own list. Everything else is dropped (counted by the caller)."""
    answers = data.get("answers")
    if not isinstance(answers, list):
        return {}
    wanted = set(numbers)
    seen: dict[int, int] = {}
    chosen: dict[int, str] = {}
    for answer in answers:
        if not isinstance(answer, dict):
            continue
        number, pattern = answer.get("number"), answer.get("pattern")
        if not isinstance(number, int) or isinstance(number, bool) or number not in wanted:
            continue
        seen[number] = seen.get(number, 0) + 1
        if isinstance(pattern, str):
            by_key = {_norm(p): p for p in patterns_by_number.get(number, [])}
            if _norm(pattern) in by_key:
                chosen[number] = by_key[_norm(pattern)]
    return {n: p for n, p in chosen.items() if seen[n] == 1}


# --- quick answers to a search (nothing is stored; shown labelled as unchecked AI) --------

QUICK_ANSWER_SYSTEM = (
    "You help learners prepare for exams and job interviews. You answer briefly and "
    "plainly so a learner can check their understanding. Never claim or imply that your "
    "answer comes from an official or previous-year paper, and never invent exam "
    "patterns, cut-offs, marks or statistics. If you are not sure, say so instead of "
    "guessing." + UNTRUSTED_RULE
)

QUICK_ANSWER_SCHEMA: dict[str, Any] = {
    "type": "object",
    "properties": {
        "answer": {"type": "string"},
        "confident": {"type": "boolean"},
    },
    "required": ["answer", "confident"],
    "additionalProperties": False,
}
QUICK_ANSWER_MAX_QUERY = 300
MAX_QUICK_ANSWER = 2000


def query_language(text: str) -> str:
    """'hi' when the search is written in Devanagari, else 'en'."""
    return "hi" if any("ऀ" <= ch <= "ॿ" for ch in text) else "en"


def quick_answer_prompt(*, query: str, exam_name: str | None) -> str:
    preparing = f"preparing for {exam_name}" if exam_name else "preparing for an exam"
    return (
        f"A learner {preparing} searched their notes for:\n{material(query)}\n\n"
        "None of their imported papers has a matching question. Answer in at most 120 "
        f"words, in {LANGUAGE_NAMES[query_language(query)]}. If the search is a question, "
        "give the answer first and then the key reason in a sentence or two. If it is a "
        "topic, explain the core idea and one thing that is commonly asked about it. "
        "Before responding, independently check each calculation and ensure every step "
        "supports the final answer. In word problems, track the quantity actually sold "
        "and the price charged. For sequences check the rule against every term. "
        "For coding questions, apply the proposed rule to each supplied example before "
        "using it on the new word. Confirm the chosen option matches the calculated answer. "
        "Give only the final checked reasoning, without tentative or contradictory steps. "
        "Set confident to false if you are not sure the answer is correct or the search "
        "is unclear."
    )


def validate_quick_answer(data: dict[str, Any]) -> tuple[str | None, bool]:
    """Returns (answer or None if unusable, whether the model was confident)."""
    text = data.get("answer")
    confident = data.get("confident") is True
    if not isinstance(text, str) or not (0 < len(text.strip()) <= MAX_QUICK_ANSWER):
        return None, confident
    if re.search(
        r"\b(?:wait[,.:]|let me (?:recheck|recalculate|check)|on second thought|correction:)",
        text,
        re.IGNORECASE,
    ):
        confident = False
    return unicodedata.normalize("NFC", text.strip()), confident


# --- on-demand solutions for a question (nothing is stored; shown as unchecked AI) ----------

MAX_SOLUTION = 3000
SolutionStyle = Literal["standard", "simple"]

SOLUTION_SCHEMA: dict[str, Any] = {
    "type": "object",
    "properties": {
        "solution": {"type": "string"},
        "confident": {"type": "boolean"},
    },
    "required": ["solution", "confident"],
    "additionalProperties": False,
}

_SOLUTION_STYLES: dict[SolutionStyle, str] = {
    "standard": (
        "Write the solution exactly as a learner preparing for an exam would want it, at most "
        "200 words: 1) name the concept or method in one line, 2) give the step-by-step "
        "working that leads to the answer, 3) say in one line why the correct option fits, "
        "4) for each wrong option, one short line on why it fails (when the options allow), "
        "5) end with a one-line recap of the answer."
    ),
    "simple": (
        "Write the solution in the plainest words, as for a beginner: no jargon, short "
        "sentences, one idea per step, at most 150 words. Explain every technical word "
        "you must use."
    ),
}


def solution_prompt(
    *,
    stem: str,
    options: list[str],
    correct: int,
    subject: str | None,
    language: str,
    style: SolutionStyle = "standard",
) -> str:
    question = material(f"{stem}\n\nOptions:\n{_fmt_options(options)}")
    return (
        f"Subject: {subject or 'not given'}\n"
        f"Question:\n{question}\n\n"
        f"The correct answer is option ({correct}).\n\n"
        f"{_SOLUTION_STYLES[style]} Write in {LANGUAGE_NAMES[language]}. "
        "Set confident to false if you think the given answer may be wrong or the question "
        "is unclear."
    )


def validate_solution(data: dict[str, Any]) -> tuple[str | None, bool]:
    """Returns (solution or None if unusable, whether the model was confident)."""
    text = data.get("solution")
    confident = data.get("confident") is True
    if not isinstance(text, str) or not (0 < len(text.strip()) <= MAX_SOLUTION):
        return None, confident
    return unicodedata.normalize("NFC", text.strip()), confident


# --- topic lessons and knowledge checks (nothing is stored; shown as unchecked AI) --------

TOPIC_SYSTEM = (
    "You are a patient tutor for learners preparing for competitive multiple-choice exams. "
    "You teach and test one topic at a time with original material. Never claim or imply "
    "that anything you write is from an official or previous-year paper, and never invent "
    "exam patterns, cut-offs, marks, weightage or statistics. If you are not sure something "
    "is correct, say so instead of guessing." + UNTRUSTED_RULE
)

LESSON_SCHEMA: dict[str, Any] = {
    "type": "object",
    "properties": {
        "overview": {"type": "string"},
        "key_points": {"type": "array", "items": {"type": "string"}},
        "example_question": {"type": "string"},
        "example_answer": {"type": "string"},
        "common_mistakes": {"type": "array", "items": {"type": "string"}},
        "confident": {"type": "boolean"},
    },
    "required": [
        "overview",
        "key_points",
        "example_question",
        "example_answer",
        "common_mistakes",
        "confident",
    ],
    "additionalProperties": False,
}
TOPIC_NAME_MAX = 100
MAX_LESSON_OVERVIEW = 1500
MAX_LESSON_POINT = 400
MAX_LESSON_EXAMPLE = 1000
MIN_KEY_POINTS = 3
MAX_KEY_POINTS = 8
MAX_MISTAKES = 5
# A knowledge check needs at least this many usable questions; fewer give no fair verdict.
MIN_QUIZ_QUESTIONS = 3


@dataclass(frozen=True)
class TopicLesson:
    overview: str
    key_points: list[str]
    example_question: str | None
    example_answer: str | None
    common_mistakes: list[str]
    confident: bool


def _topic_line(topic: str, subject: str | None, exam_name: str | None) -> str:
    where = f" ({subject})" if subject else ""
    exam = exam_name or "a competitive exam"
    return f"A learner preparing for {exam} chose the topic{where}:\n{material(topic)}"


def topic_lesson_prompt(
    *, topic: str, subject: str | None, exam_name: str | None, language: str
) -> str:
    return (
        f"{_topic_line(topic, subject, exam_name)}\n"
        "They are new to it. Teach it from the beginning, in "
        f"{LANGUAGE_NAMES[language]}:\n"
        "- overview: what the topic is and why it matters, in at most 120 words of plain "
        "language.\n"
        f"- key_points: {MIN_KEY_POINTS} to {MAX_KEY_POINTS} short points (rules, formulas, "
        "facts or steps) a learner must know to answer questions on it.\n"
        "- example_question and example_answer: one original exam-style question and its "
        "worked answer, step by step. Leave both empty if the topic has no sensible example.\n"
        f"- common_mistakes: up to {MAX_MISTAKES} mistakes learners often make on it.\n"
        "Set confident to false if you are not sure the content is correct or the topic name "
        "is unclear."
    )


def _clean_list(value: Any, *, limit: int, item_max: int) -> list[str] | None:
    """The cleaned strings, or None when the list is malformed (never trimmed silently)."""
    if not isinstance(value, list) or len(value) > limit:
        return None
    if not all(isinstance(v, str) and 0 < len(v.strip()) <= item_max for v in value):
        return None
    return [unicodedata.normalize("NFC", v.strip()) for v in value]


def validate_lesson(data: dict[str, Any]) -> TopicLesson | None:
    """The lesson, or None when any part is unusable."""
    overview = data.get("overview")
    if not isinstance(overview, str) or not (0 < len(overview.strip()) <= MAX_LESSON_OVERVIEW):
        return None
    points = _clean_list(data.get("key_points"), limit=MAX_KEY_POINTS, item_max=MAX_LESSON_POINT)
    mistakes = _clean_list(
        data.get("common_mistakes"), limit=MAX_MISTAKES, item_max=MAX_LESSON_POINT
    )
    if points is None or len(points) < MIN_KEY_POINTS or mistakes is None:
        return None
    question, answer = data.get("example_question"), data.get("example_answer")
    if not isinstance(question, str) or not isinstance(answer, str):
        return None
    question, answer = question.strip(), answer.strip()
    # Both or neither: a question without its worked answer (or the reverse) is unusable.
    if bool(question) != bool(answer):
        return None
    if len(question) > MAX_LESSON_EXAMPLE or len(answer) > MAX_LESSON_EXAMPLE:
        return None
    return TopicLesson(
        overview=unicodedata.normalize("NFC", overview.strip()),
        key_points=points,
        example_question=unicodedata.normalize("NFC", question) if question else None,
        example_answer=unicodedata.normalize("NFC", answer) if answer else None,
        common_mistakes=mistakes,
        confident=data.get("confident") is True,
    )


def topic_quiz_prompt(
    *,
    topic: str,
    subject: str | None,
    exam_name: str | None,
    language: str,
    count: int,
    option_count: int,
) -> str:
    return (
        f"{_topic_line(topic, subject, exam_name)}\n"
        f"They say they already know it. Write {count} original multiple-choice questions "
        f"that check whether they really do, in {LANGUAGE_NAMES[language]}: start easy and "
        "get harder, and cover different parts of the topic. Each has exactly "
        f"{option_count} distinct options, exactly one correct option "
        "(correct_option is 1-based) and a short explanation of why it is correct."
    )


# --- checking a learner's own answer (nothing is stored; shown as unchecked AI) ------------

ANSWER_CHECK_SCHEMA: dict[str, Any] = {
    "type": "object",
    "properties": {
        "verdict": {"type": "string", "enum": ["correct", "partly", "incorrect"]},
        "feedback": {"type": "string"},
        "ideal_answer": {"type": "string"},
        "paper_answer": {"type": "string", "enum": ["agrees", "differs", "none"]},
        "confident": {"type": "boolean"},
    },
    "required": ["verdict", "feedback", "ideal_answer", "paper_answer", "confident"],
    "additionalProperties": False,
}
ANSWER_CHECK_MAX_ANSWER = 4000
MAX_CHECK_FEEDBACK = 1500
MAX_CHECK_IDEAL = 2500
ANSWER_VERDICTS = ("correct", "partly", "incorrect")


@dataclass(frozen=True)
class AnswerCheck:
    verdict: str
    feedback: str
    ideal_answer: str
    # "agrees" / "differs": how the AI's own answer compares with the paper's; None without one.
    paper_answer: str | None
    confident: bool


def answer_check_prompt(
    *, stem: str, passage: str | None, paper_answer: str | None, answer: str, language: str
) -> str:
    context = f"Passage:\n{material(passage)}\n\n" if passage else ""
    paper = (
        "The answer printed in their paper (it may contain reading errors, or be wrong):\n"
        f"{material(paper_answer)}\n\n"
        if paper_answer
        else "Their paper prints no answer for this question.\n\n"
    )
    return (
        f"A learner is solving a question from their own imported paper.\n\n{context}"
        f"Question:\n{material(stem)}\n\n{paper}"
        f"The learner's answer:\n{material(answer)}\n\n"
        f"Work out the correct answer yourself first. Then, in {LANGUAGE_NAMES[language]}:\n"
        "- verdict: correct, partly or incorrect for the learner's answer, judged on meaning, "
        "not wording or spelling.\n"
        "- feedback: at most 80 words on what is right and what is missing or wrong.\n"
        "- ideal_answer: a short, complete answer to the question.\n"
        "- paper_answer: agrees if the paper's answer matches yours, differs if it does not "
        "(say why in the feedback), none if the paper prints no answer.\n"
        "Set confident to false if you are not sure what the correct answer is."
    )


def validate_answer_check(data: dict[str, Any], *, has_paper_answer: bool) -> AnswerCheck | None:
    """The check, or None when any part is unusable or contradicts what was sent."""
    verdict, feedback, ideal = data.get("verdict"), data.get("feedback"), data.get("ideal_answer")
    paper = data.get("paper_answer")
    if verdict not in ANSWER_VERDICTS:
        return None
    if not isinstance(feedback, str) or not (0 < len(feedback.strip()) <= MAX_CHECK_FEEDBACK):
        return None
    if not isinstance(ideal, str) or not (0 < len(ideal.strip()) <= MAX_CHECK_IDEAL):
        return None
    if has_paper_answer:
        if paper not in ("agrees", "differs"):
            return None
    elif paper != "none":
        return None
    return AnswerCheck(
        verdict=str(verdict),
        feedback=unicodedata.normalize("NFC", feedback.strip()),
        ideal_answer=unicodedata.normalize("NFC", ideal.strip()),
        paper_answer=str(paper) if has_paper_answer else None,
        confident=data.get("confident") is True,
    )
