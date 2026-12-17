# PrepLoop — Features and Responsibilities

A plain-language reference for the operator, testers and reviewers. Everything listed here is
implemented in the app; where a feature is labelled or gated, the label/gate is stated. Last
updated 2026-12 (migrations 0001–0071).

---

## What PrepLoop is

PrepLoop is a **personalised exam-preparation app** for multiple-choice exams, in **English and
Hindi**. SSC CGL and SSC CHSL are featured; the catalog also covers RRB NTPC, JEE and NEET as the
operator publishes verified formats, and learners can add **any exam of their own** with their own
subjects and topics.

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
- Two-column pages (text or scan) are flagged so question order is checked.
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
