# Phase 12 — Study Anywhere: any exam, any PDF, genuinely repeated models

Program plan derived from a code audit (2026-12) of the brief's five sections. Current state
is from `docs/app-features.md` (migrations 0001–0071) plus three read-only code audits; every
"implemented" claim below was verified against files and lines in the checkout.

## Audit verdict in one paragraph

The platform is already multi-exam at the data level (exam profiles, 2–6 options, descriptive
kind, 12 content languages, custom stages, counting units) and the extraction pipeline already
stores per-page provenance, figures with boxes, and never-guessed review flags. The brief's real
gaps are: (1) every upload *requires* an exam and the import sheet doesn't even let the learner
pick one; (2) extraction provenance stops at the page level — no per-item coordinates, no
regional re-OCR, no split/merge/move in review, reading order is flagged but never reconstructable;
(3) the repeated-model matcher is lexical and topic-blocked — no task/units/negation signals, no
reprint-vs-variant distinction, transitive merges with no pairwise evidence and no
confirm/reject/split; (4) study actions (compare, method explanation, unseen variant, later
revision) don't exist beyond "practise by pattern".

## Requirements → state → gap map

### 1. Entry points

| Requirement | State | Gap |
|---|---|---|
| Upload without an exam ("Study a PDF") | Missing. `documents.exam_code` NOT NULL (models/document.py:82), upload endpoint requires it (endpoints/documents.py:119), import sheet force-picks the active exam (documents_screen.dart:258-262). | Make `exam_code` nullable end to end (documents + questions), add a "No exam — just study this" choice, keep documents/question bank/review/flashcards working without an exam. |
| Choose exam at upload | Partial | `_ImportSheet` has no exam picker (only language). Add a picker over the catalog + custom exams. |
| Custom exam fields | Partial | Create flow has name, kind, options-per-question, languages, dates, stages, marking — but NOT subjects/topics; add them to `CustomExamCreate` + builder step (bulk-create topics). |
| MCQ/4-option assumptions | Implemented | Options are profile-driven (2–6, OPTION_LIMIT 9 fallback); no fixed 4 in code. |
| Descriptive exams | Implemented | `kind descriptive|mixed` + `/descriptive/*` practice. |
| UI languages beyond en/hi | Not required | Content supports 12 languages; UI stays en/hi (out of scope for this phase). |
| Learner-defined timed practice | Partial | Per-question drills exist (`per_question_seconds`, labelled). Missing: a whole-paper learner-defined timed test from the exam's own custom stage. Add `MockCreate.learner_stage` (labelled "your own format — not official"). |
| Post-upload organization (course/subject/collection) | Missing | Add a `collections` concept later (increment 4). |

### 2. Extraction trust

| Requirement | State | Gap |
|---|---|---|
| Per-item provenance | Partial | source_pages, figures with kind/page/box, extracted_by, per-page method/reasons, option-level figures. Missing: text-coordinates per option/stem, a table entity, a study-excerpt entity, per-item (not per-page) method. |
| Regional OCR retry | Missing | Whole-page OCR only. Add crop-render + Tesseract for a box, store the re-OCR record, let the reviewer accept the text. |
| Reading order | Flagged only | Two-column/rotated pages are flagged, never reordered. Add a reviewer action to re-segment with a column-swapped order and keep the original. |
| Key matching by identifiers | Partial | Joins by printed number; refuses ambiguous/restarted numbering (kept out of scoring — verified). Official keys match by `external_id`. Missing: use section/set/booklet when present to disambiguate before refusing. |
| Review: field beside crop | Partial | Figures render inline and the source page is shown; no true split view. |
| Review: correct option | Implemented | Edit/add/remove options. |
| Review: move figure / split / merge | Missing | Add `PATCH /questions/{id}/figures/{fid}` (box), `POST /questions/{id}/split`, `POST /questions/{id}/merge`. |
| Issue prioritization | Partial | `REVIEW_FIRST_CODES` gates bulk verify; no severity ordering in the review queue. Order meaning/scoring issues first. |
| Unreadable-page explanation | Missing | Page review reasons are never shown in the app; add a page list with localized, actionable labels (e.g. "Tesseract hindi data missing"). |

### 3. Repeated models

| Requirement | State | Gap |
|---|---|---|
| Retrieval | Partial | Lexical (numbers/names masked, char 4-grams) but block-scoped to topic/subject; no cross-topic/subject/language pass, no pattern-signal re-rank. |
| Evaluation features | Missing | No task/quantities/units/reasoning-steps/answer-format/negation/passage signals. |
| least/greatest, true/false | Missing (real FP risk) | These pairs currently group (one-token difference). Add marker tokens that veto/demote links. |
| Translations + duplicate uploads excluded | Implemented | `translation_of_id`/`duplicate_of_id` filtered in counts and groups. |
| Reprint vs variant vs concept vs type | Missing | Add exact-normalized reprint detection + a recurring-concept level for the learner's own material with excerpts (mirror `concept_hints`, scope=mine). |
| Transitive merge control | Partial | Union-find merges chains; no pairwise evidence, no confirm/reject/split. Add per-pair evidence + reviewer endpoints + UI. |
| Counts display ("6 questions across 3 sittings") | Implemented | `repeatsInPapers`/`repeatsInSessions` + evidence links. |

### 4. Study actions

| Requirement | State | Gap |
|---|---|---|
| Compare two examples | Missing | New model-detail screen with a side-by-side view. |
| Method explanation | Missing | New endpoint (AI, labelled; deterministic template fallback when AI is off). |
| Unseen variant before solution | Partial | AI generation exists per question; ladder exists per topic. Add model-level "try an unanswered question of this model" (no AI needed) + optional AI variant. |
| Later revision on fresh variants, tracked separately | Missing | Model-tagged revision scheduling + "fresh" flag in practice results (answered-before tracking). |
| Single-document value | Partial | Counts still render with small-sample caveats; search/flashcards work. Add "what another paper would enable" messaging. |
| Practice by pattern | Implemented | Server filter + mobile entry points (verified). |

### 5. Benchmark and measurement

Fixtures to build in `tests/pdf_factory.py` (synthetic, permitted): clean digital paper, two-column
scan, bilingual paper, section-restarted numbering, math/diagram-heavy page, descriptive paper,
textbook chapter (prose + worked example + exercises + answer table), lecture notes (no questions).
Acceptance cases from the brief become tests in a new `tests/benchmark/` module; metrics
(question recovery, key correctness, review time proxy = issue counts, match precision/recall,
time-to-first-action proxy = steps to a practice session) are recorded in this doc's appendix
before and after each increment. Learner-pilot outcomes (return visits, variant practice choice)
are explicitly out of scope for synthetic measurement and are listed for the pilot.

## Increments (implementation order)

- **Increment 0 — benchmark fixtures + baseline** (`tests/pdf_factory.py` additions,
  `tests/benchmark/`; record baseline numbers in the appendix below).
- **Increment 1 — entry points end to end**: nullable `exam_code` (migration 0072: documents +
  questions; endpoint; service; schemas; mobile import sheet picker + "no exam" choice; document
  list/search/review without an exam); subjects/topics in custom-exam creation; upload-sheet exam
  picker; learner-defined timed practice from custom stages.
- **Increment 2 — extraction trust**: regional re-OCR endpoint + review action; figure move
  (PATCH); split/merge endpoints + review UI; review-queue severity ordering; page-reason list
  with actionable labels; section/set-aware key matching; column-swap re-segmentation action.
- **Increment 3 — model matcher v2**: feature tokens + vetoes (least/greatest/true/false,
  quantities+units, passage presence, answer format); reprint detection; cross-block retrieval
  pass; per-pair evidence + confirm/reject/split endpoints + UI; recurring concepts for own
  material.
- **Increment 4 — study actions + organization**: model detail screen (compare / method / unseen
  variant / revise later); fresh-vs-memorized tracking; single-document guidance; collections
  (course/subject/collection) for post-upload organization.
- **Increment 5 — acceptance runs, measurement, docs** (refresh `docs/app-features.md` and
  CLAUDE.md, close the loop on the six acceptance journeys).

Everything stays on the existing product rails: never silently fix, verified-only practice,
AI labelled and optional, suggestions never counted, source attribution everywhere.

## Appendix — baseline measurements

The six original acceptance journeys had four passes and two expected failures before the
changes. Standalone upload and distinguishing the requested price were the failures. All six
subsequently passed. Additional cases cover section-scoped and booklet-scoped answer keys.

The following local measurements use generated fixtures from `tests/pdf_factory.py`. The
two-column scan ran through installed Tesseract. The raw comparison for the digital columns
uses PDFium's text output with the same question segmenter.

| Fixture | Observed result |
|---|---|
| Clean digital paper | 5 of 5 questions and all 5 printed keys recovered |
| Two-column digital paper | 24 of 24 questions, compared with 12 using raw text order |
| Two-column scan | 12 of 12 question numbers recovered by OCR, layout flagged for review |
| Bilingual digital paper | Both questions and both printed keys recovered |
| Chapter with exercises | 2 exercises and 2 printed keys recovered |
| Lecture notes | Searchable prose and 0 questions |
| Descriptive paper | 3 question prompts recovered |

The fixtures measure these known documents. Production precision, reviewer time and learning
outcomes require representative learner material and a pilot.

The 12 labelled development pairs in `tests/benchmark/method_pairs.json` have six shared
methods and six lookalikes. The previous matcher linked one positive and six negatives. The
updated matcher links three positives and zero negatives. It still misses differently worded
speed, coin probability and right-triangle problems. These examples were used during development.
Run `pytest -s tests/benchmark/test_method_quality.py` from the API directory to reproduce the
current counts.
