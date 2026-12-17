# PrepLoop — Features and Responsibilities

A plain-language reference for the operator, testers and reviewers. Everything listed here is
implemented in the app; where a feature is labelled or gated, the label/gate is stated. The
"under the hood" section below describes the algorithms (PDF scanning, repeat detection, scoring,
scheduling). Last updated 2026-12 (migrations 0001–0072).

---

## What PrepLoop is

PrepLoop helps learners study for a catalog exam, create their own exam, or study a PDF on its
own. A chapter or set of lecture notes can be read, searched and turned into revision cards.
Papers can contain multiple-choice, typed-answer and descriptive questions. The interface is
available in English and Hindi. Featured exams include SSC CGL and SSC CHSL.

Learners bring their own study material — previous-year papers, scanned PDFs, notes. PrepLoop reads
it, organises it into questions, and turns it into a personal loop:

```
import papers → extract & organise questions → practise / flashcards →
track weak topics → scheduled revision → reminders → measurable progress
```

Platforms: **web app** (live), **Android** (release-ready; store publishing in progress), **iOS**
(not built yet — needs a Mac).

---

## Features

### 1. Import papers (PDF)

- Upload PDF papers and study material (≤ 25 MB, ≤ 300 pages).
- The worker reads each page from the PDF's text layer, falling back to **OCR** (Tesseract,
  English + Hindi) for scanned pages; unreadable pages are **flagged for review, never fixed**.
- The reader retains the original page, extracted text and available line coordinates. Learners
  can search within the PDF, inspect highlighted source lines, retry OCR on a selected region
  and save a source excerpt as a revision card. A reviewer can compare a region reading with a
  question or option before applying an edit.
- Two-column pages retain a review flag. When both columns have clear sequential printed question
  numbers, extraction reads down each column. Section-specific keys can resolve restarted numbers.
- Learners can select or create an exam during upload, choose standalone study, and add a course
  or collection label afterward.
- The app tells the learner when a paper is ready ("Ready · 87 questions found · 9 need a look").
- If the rules can't read a paper's layout at all, the app **offers "Read with AI"** (only when the
  learner starts it; pages are sent to the AI service).

### 2. Question bank

- The segmenter turns page text into questions: stems, options, answers, explanations, shared
  passages, sections, printed question numbers, and figures cropped from the page.
- Every uncertain result becomes a **review issue** with a reason code (missing answer, ambiguous
  boundary, unreadable text, repeated option labels, …). **Nothing is silently "corrected".**
- Answer keys are matched **by question number, never by position**; conflicting answers are left
  for the reviewer.
- A reviewer (the learner, in their own papers) edits, verifies or rejects each question; verified
  questions carry where the answer came from ("the paper said (b) 30").
- Q&A notes without options are stored as written questions and can become flashcards.
- Figures, diagrams and formulas drawn as graphics are cropped and shown as printed.

### 3. Practice

- Practice by **topic, subject, pattern (question type) or mixed**, with instant feedback,
  explanations and answer origin labels.
- Works **offline**: a saved pack of verified questions keeps practice going without a connection;
  answers are queued and re-checked by the server later.
- Typed-in (TITA) questions and the extended formats (multiple-correct with partial marks,
  numeric, match, ordering, fill-in-the-blank) are supported where the exam uses them.
- **Solve this paper**: work through an imported paper in printed order, on the device, without
  changing the bank.

### 4. Mock tests

- Timed mocks are built **only from verified official exam formats**, each recorded with its
  official source; marking, negative marking, sections and timers follow the notice exactly.
- Formats in effect today (e.g. SSC CGL 2026 Tier-I with 15-minute sectional timers) are available;
  drafts and invented formats are never offered.
- A **server-side timer** prevents cheating the clock; expiry auto-submits.
- An optional **honest percentile** on a fixed weekly paper: only identical papers and opted-in
  learners are compared; no ranks, always labelled.

### 5. Repeated models (the product's core insight)

- Across the learner's own papers (or the shared bank), PrepLoop counts which **topics** and which
  **question types** keep coming back, by year and by paper, with "last seen" and "in the last 3
  papers" — **facts about the past, never predictions**.
- **Worded-alike groups** find "the same question with new numbers/names" (numbers and names are
  masked; OCR damage is tolerated). Shown as a hint, never counted as a reviewed classification.
- **Repeat Radar** (opt-in): pooled, agreed counts across learners so new users see what repeats
  before importing anything. Nothing personal is shared; counts publish only when ≥ 2 accounts
  agree.
- "Not repeated" shows syllabus topics and question types these papers did **not** ask — labelled
  "not a prediction".

### 6. Revision & reminders

- Concepts and verified questions become **flashcards** on a Day 1/4/7 schedule that adapts to
  Good/Easy/Hard/Forgot answers.
- Wrong practice answers can add the question to revision automatically (optional).
- One daily **reminder** (inexact alarm, no special permissions) that survives reboots; fully under
  the learner's control.

### 7. Progress & analytics

- **Weak topics with reasons** (accuracy, repeated mistakes, time per question, stale knowledge) —
  every reason shown and explained.
- A **daily study plan** on Home where every item explains itself.
- **Readiness view**: syllabus coverage and activity evidence — never a score or pass chance.
- **Speed training**: right-but-slow detection against the exam's official time targets, and timed
  drills.
- **Mastery per topic** with named, visible rules.
- **Weekly review** and an honest **streak/focus** system (no guilt mechanics; every number is
  real).

### 8. AI assistance (always labelled)

AI is **off unless the operator configures a key**, and every AI output is labelled
"AI-generated · not checked" or goes through review before use:

- **Solutions**: step-by-step on-demand solutions for verified questions, standard or "simple
  words" style.
- **Explanations**: drafted for verified questions, shown only after a reviewer approves them.
- **Quick answers** to searches nothing matched (nothing stored).
- **Search answers (RAG)**: answers **only from the learner's own material**, with the sources it
  cites; "not found" when nothing matches.
- **Topic lessons and knowledge checks**, **practice question generation**, the **Challenge
  Ladder** (5 questions, each harder, checked against the source material).
- **Read a paper with AI**, **AI topic/pattern suggestions** (must pick from the existing
  taxonomy), **answer checking** when solving a paper, **current-affairs cards**, and **written
  (descriptive) practice** with estimated marks.
- AI is **never** used in mock tests, never presents output as official previous-year content, and
  never decides anything silently.

### 9. Accounts, sync & privacy

- Sign in with **email + password** (Argon2id hashing, short-lived access tokens, rotating refresh
  tokens). Minimum age 18 confirmed at sign-up.
- Concepts, flashcards, topics and settings **sync across devices** (last-writer-wins, conflicts
  kept as notes).
- Signed-in **devices list** with remote sign-out; password reset and email verification codes.
- **Export everything** and **delete the account** (in the app, with the password) — deletion
  removes rows and files immediately.
- **No ads. No third-party analytics or tracking.** Emails are transactional only. The web app
  loads no resources from Google (fonts bundled, CanvasKit served from the site).

### 10. Languages & accessibility

- Full UI in **English and Hindi**; papers, syllabus and notes in many Indian languages (bundled
  Noto fonts, offline).
- Accessibility tests enforce labelled controls, large tap targets, contrast (light/dark) and 2×
  text; reduced-motion respected.

### 11. PrepLoop Plus (optional subscription)

- Plus unlocks AI assistance (monthly allowance, usage shown) — practice, mocks, flashcards,
  progress and paper import all work **without** Plus.
- Billing: Google Play (Android), Paytm/Razorpay (web). Apple payments and web auto-renewal are
  **not built yet**.

---

## How it works — the algorithms (under the hood)

The pipeline is **deterministic rules first, AI only when asked**. Pure functions in
`services/api/app/domain/` implement every rule and are unit-tested; nothing is silently guessed.

### A. How an uploaded PDF is scanned

1. **Upload guards** — rate limit per client, declared size, streamed to a temp file with a size
   cap and SHA-256, content checked for the magic bytes `%PDF-` (never the filename/MIME), then
   opened with PDFium (pypdfium2, Apache/BSD-licensed): encrypted, damaged or empty PDFs are
   rejected.
2. **Page-by-page text extraction** — the PDF's text layer is used when trustworthy; otherwise the
   page is rendered at **300 DPI** and read by **Tesseract OCR** (English, or Hindi+English for
   Hindi papers).
   The text layer is rejected when: < 25 meaningful characters, > 1 % U+FFFD replacement
   characters, or a Hindi document with < 5 % Devanagari (legacy fonts like Kruti Dev extract as
   Latin gibberish).
3. **Quality flags, never fixes** — OCR mean word confidence < 70 %, "OCR found no text", OCR
   unavailable/failed, page script (Devanagari/Latin/mixed), a Devanagari page in an English
   paper, and **two-column layouts** all become review flags. Two columns are detected from
   character positions (lines split at gaps > 4 % of the page width; both halves need ≥ 5 lines,
   ≥ 60 % of lines inside the halves, ≤ 25 % running across the middle) and, for scanned pages,
   from Tesseract's per-word boxes.
4. **Segmentation (a deterministic state machine, `app/domain/segmentation.py`)** turns page text
   into questions:
   - question starts: strong markers `Q.12` / `Question 12` / `प्रश्न 12`, or plain `12.` only when
     the paper uses no strong markers **and** the number is the next expected one;
   - options: inline `(1)…(4)`, `(a)…(d)`, line-start `a.` / `A)` / `1.`, several per line,
     decimal numbers excluded;
   - passages: `Directions/Read/निर्देश` lines with a stated range link to those questions; an
     opener without a range links the next question (or the next N when the passage says how many)
     and flags `passage_range_unclear`;
   - answer keys: joined **by question number, never by position** — pair patterns
     (`1-(3)`, `1. b`, `Q1 (c)`, `21. Ans. (3)`, `21. उत्तर (3)`), table rows of numbers followed
     by rows of answers, letters mapped to option positions; a mismatch is reported, never shifted
     onto the wrong question;
   - explanations joined by number; sections from known subject headings; "Correct Answer:
     Option 2" inline styles; mostly option-less papers are read as written Q&A notes instead.
5. **Figures** — PDFium page layouts (text lines, image objects, vector paths) are analysed
   geometrically: decorations repeated across pages are ignored, touching objects above a minimum
   size form one figure, labels inside a figure are kept out of the question text, and each figure
   is assigned to its stem or option and rendered at 2× (144 DPI) as PNG. Questions whose maths or
   diagrams cannot be read are flagged and shown as printed.
6. **Every uncertainty becomes an issue** (missing answer, incomplete options, ambiguous boundary,
   repeated option labels, …); approving a question is refused while issues are open. When the
   rules can't read a paper at all, the app offers **"Read with AI"** (vision model reads the
   rendered pages; each question is compared to its page text and mismatches are flagged).

### B. How repeated questions are found and marked

1. **Topic suggestion** — keyword scoring (`app/domain/topics.py`): each matching keyword scores
   its word count, **three times as much in the question's first sentence** (where SSC questions
   state the task); the paper's section heading limits the subject; ties or no match → no
   suggestion. The reason ("Matched 'venn diagram'") is stored and shown.
2. **Pattern (question type) suggestion** — the same keyword scoring, **only within the question's
   topic**, with tolerance for PDF hyphenation ("letter -cluster"). An optional AI step picks only
   from the topic's own list; anything off-list is ignored.
3. **Confirmed vs suggested** — counts use **confirmed** classifications only (approved by the
   reviewer / accept-all); suggestions are shown separately as "+n not yet reviewed".
4. **Counting by paper and year** — distinct papers via the exam's `counting_unit` (a paper, or
   one sitting: confirmed date + shift + session count once); year breakdowns use **confirmed
   paper dates only**; undated papers are counted overall and listed as undated.
5. **Worded-alike groups** (`app/domain/similarity.py`) — stems are normalised (Unicode NFKC,
   casefolded, punctuation dropped, **numbers masked**), then compared as cosine similarity of
   word unigrams + bigrams. A pair links when **any** of these holds:
   - word cosine ≥ **0.8** (the same question with new numbers);
   - the same measure with **capitalised words (English names/places) masked** ≥ 0.8 (same model,
     new names; Hindi names have no case and are not masked);
   - **character 4-gram** cosine over the masked tokens ≥ **0.9** (OCR misspellings, words run
     together).
   Each pair in a suggested group must match. The matcher checks task words, explicit units and
   math operators. Answer format and passage dependence are included in the learner report. Two
   explicit method rules can retrieve candidates across topics: successive percentage changes
   and inferring an author's stance. The report shows the basis, links to examples, and lets a
   learner confirm or reject a comparison or practise a verified variant absent from their session
   history. Suggested groups remain separate from reviewed topic and model counts.
6. **Repeat Radar** — opt-in pooling across learners: a shift = exam + confirmed date + shift;
   each account contributes once per shift; a shift publishes only with **≥ 2 accounts**, and a
   count only when **≥ 2 accounts report the same number** (partial reviews withhold rather than
   guess). Nothing identifiable leaves the account.
7. **Recency fields** — `last_seen_year` = the most recent confirmed year; `in_recent_papers` =
   how many of the **3 most recent dated papers** it appeared in. Facts about the past, never
   predictions.

### C. Other notable algorithms

| Area | Algorithm |
|---|---|
| Practice scoring | Server-side Decimal scoring with per-item snapshots; answers carry `client_seq` (highest wins), submission is idempotent. Mocks mark by section, then negative fraction, then per-question negative marks — all from the verified format. |
| Mock timer | Server `deadline_at`; expiry auto-submits lazily — the clock cannot be cheated. |
| Typed answers | Numeric answers compared by value (tolerance where the format says so). |
| Revision | Stored Day 1/4/7 ladder; each review adapts Good/Easy/Hard/Forgot. (FSRS is evaluated offline as an operator check; the ladder remains the scheduler.) |
| Honest percentile | A fixed weekly paper uses `weekly_seed(format, ISO week)` so everyone gets the same questions; results compare only on identical papers (`fixed_key` fingerprint), only opted-in learners' first attempts, published only above a minimum account count. |
| Weak topics | Named, visible rules: accuracy thresholds, repeated mistakes (wrong in 2+ sessions), slow (≥ 1.5× the learner's own pace over 10+ timed answers), stale (21+ days). |
| Speed targets | Seconds-per-question from the verified format in effect; "right but slow" when > 1.5× target. |
| Search / RAG | PostgreSQL full-text (`to_tsvector('simple')`, `ts_rank_cd`, OR-prefix `tsquery`) over the learner's own pages/questions/concepts, scoped to their account **before** ranking; the answer may cite only sources it was sent (unknown `[S#]` markers reject the answer). |
| AI output checks | JSON-schema structured output, then our own validators; generated questions must not copy the source (≥ 95 % difference with numbers kept) or repeat the session (≥ 80 %); ladder steps are independently re-solved (up to 2 regenerations) before they show. |
| Accounts | Argon2id password hashing; 15-minute HS256 access tokens; rotating refresh tokens stored hashed with family reuse detection. |
| Sync | Per-entity schemas, `sync_seq` cursor, last-writer-wins with tombstones; stale edits become conflict notes; per-account advisory lock. |
| Prompt safety | All learner text goes into `<material>` blocks with neutralised tags; every system prompt says it is data, never instructions; prompt version `p13`. |

Sources: `docs/document-ingestion.md`, `docs/question-bank.md`, `docs/insights.md`, `docs/ai.md`,
`docs/practice.md`, `docs/accounts-sync.md` and the `app/domain/` modules.

---

## Responsibilities (the product's promises)

1. **Verified vs AI-generated is never blurred.** Every AI item is labelled; every question shows
   its origin (paper vs AI); AI never reaches mock tests.
2. **Uncertainty is flagged, never silently fixed.** OCR, parsing and classification problems
   become review issues for a person.
3. **No invented exam facts.** Patterns, counts, cut-offs and marking come only from verified
   official formats with recorded sources.
4. **No predictions or guarantees.** The app shows what happened in the learner's papers; it never
   predicts scores, selection or "important" topics for the real exam.
5. **No fake statistics.** Charts and plans are built from the learner's own recorded activity;
   dev fixtures are labelled sample data.
6. **Privacy is the default.** Papers stay private to the account; Radar sharing is opt-in and
   anonymous; no ads, no tracking; export and deletion are one action away.

## Data the app handles (summary for the Play data-safety form)

Collected: email, optional display name, internal user id, imported PDFs and the text read from
them, notes/flashcards/study plan, practice results, optional purchase state, and (only if opted
in) aggregated topic counts. **Never**: location, contacts, photos beyond chosen uploads, audio,
health, device identifiers, third-party sharing. Service providers act only on the operator's
behalf. See `docs/legal/play-data-safety.md` for the detailed form answers.

## Current status

| Area | Status |
|---|---|
| Web app | **Live** at `https://app.preploop.online/app/` |
| Backend API | **Live** at `https://api.preploop.online` (home server + Cloudflare tunnel) |
| Android | Release build pipeline ready (signed AAB via CI); Play Store publishing in progress |
| iOS | Not built (needs macOS + Xcode) |
| Known not-built | Response-sheet score checker, Apple payments, web auto-renewal, S3 object storage adapter |
