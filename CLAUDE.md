# CLAUDE.md — PrepLoop project guidance

Persistent guidance for Claude Code sessions. Keep it current when phases, commands or decisions change.

## Product scope
PrepLoop is a personalised exam-preparation app for **any multiple-choice exam** (English and Hindi), with
**SSC CGL and SSC CHSL** featured. Learners pick exams from a server-managed catalog (names only) or create their
own, and give each exam its own subjects/topics (optionally drafted by AI from their papers).
Core loop: select exam → import papers/material → extract & organise questions → practise / flashcards →
track weak topics → scheduled revision → reminders → measurable progress.

Non-negotiable product rules:
- Distinguish **verified source content** from **AI-generated content** everywhere (data model + UI labels).
- Never present generated questions as official previous-year questions.
- Never invent exam patterns, question counts, cutoffs or marking schemes; they come from configuration.
- No fake statistics, charts or question data in production flows. Dev fixtures are labelled as sample data.
- Uncertain OCR/parsing/topic results are flagged for review, never silently "fixed".
- The domain model must allow other exams later without rewrites (exam is data, not code).

## Repository structure
```
apps/mobile/        Flutter app (UI, state, offline DB, device integrations). No Python here.
services/api/       FastAPI backend (API, services, persistence, AI orchestration). No Dart here.
contracts/openapi/  Exported OpenAPI schema (scripts/export-openapi.ps1). Source of the typed client.
docs/               Architecture, API, security, testing, release docs.
scripts/            PowerShell dev utilities (setup, run, check, export).
infra/              Containers/deployment (added in Phase 2+).
```
Frontend and backend never share DB entities; they talk via explicit API schemas only.

## Architecture decisions (see docs/architecture.md for rationale)
- **Mobile:** feature-first Clean Architecture (`features/<f>/{presentation,application,domain,data}`),
  only the layers a feature actually needs. Riverpod 3 for state + DI, GoRouter (StatefulShellRoute,
  5 tabs, onboarding gate via redirect), Dio (single `dioProvider`), Material 3, gen-l10n (EN + HI),
  bundled Noto Sans Devanagari fallback. Drift/SQLite (`core/database`, schema v11)
  is the offline-first local store; repositories in `features/*/data`. Phase 2 is local-only — no sync.
- **Backend:** modular monolith. FastAPI + Pydantic v2 + pydantic-settings; routing → service → repository.
  SQLAlchemy 2 (sync, psycopg 3) + Alembic + PostgreSQL 17. Services own the transaction (commit per
  operation); domain errors (`app/domain/errors.py`) map to HTTP in `app/core/errors.py`. Versioned `/api/v1`.
- Exams are reference data, never code branches: `exams` = catalog (owner NULL; name, short_name, category,
  featured; migrations 0012/0014) + learners' private exams (`MY_...`, owner set). Topics have `owner_id` (NULL =
  shared) and `exam_codes` (NULL = every exam); ONE visibility rule (`app/services/topic_service.py`
  `topic_scope`/`visible_topics`) is used by parsing (exam subjects = extra section headings), suggestions,
  review, AI, uploads, notes. `/me/exams`, `/exams/{code}/topics`, `/topics` (+bulk), `/patterns`; optional
  `POST /ai/exams/{code}/topic-draft` (never saved). Mobile: `examCatalogProvider` (server list cached in
  `app_settings`, built-in SSC fallback), `features/exams` (selector + "More exams" search, My exams, topics).
- Exam profiles (any-exam Phase 1, docs/any-exam, migrations 0041-0043): what sets an exam apart is data. `exams` has kind,
  options_per_question (0 = varies), repeat_share, min_papers, reliable_papers, counting_unit, exam_dates (NULL = defaults in
  `services/api/data/exam_templates/defaults.json`; pure `app/domain/exam_profile.py`, `profile_of`/`profile_for`). A stage
  = one `exam_formats` row (`stage`, was `tier`); learners' own exams keep entered stages in `exams.custom_stages`, never
  verified (`GET /me/exams/{code}/stages`). Templates: `data/exam_templates/*.json`, a source per fact, status
  draft|verified|example, applied with `python -m app.cli.exam_formats template FILE --apply --reviewer NAME`. The app's
  built-in exams and defaults are generated: `python scripts/export_exam_data.py` -> `core/exams/exam_data.g.dart`.
  `RepeatRules.of(profile)` via `repeatRulesProvider`. Builder + new onboarding wording behind `AppFeatures.examProfiles`.
  Exam names must not appear in `app/` or `lib/` (test). SSC is pinned: `tests/test_ssc_characterization.py` + `tests/golden`
  (must pass unchanged every phase), and `python -m app.cli.characterize save|compare` for real papers (hashes only).
- Syllabus versions (any-exam Phase 2, migration 0044): `syllabus_versions` (exam, owner NULL = shared, effective_year NULL =
  from the start, nobody recorded it) + `syllabus_nodes` (any depth, level_label, keywords, aliases) sit OVER `topics`: a leaf
  points to the topic questions use, reused across versions so history stays. Pure `app/domain/syllabus_tree.py`
  (`in_force`, `scope_for`); with one version nothing changes. Not repeated uses the version in force for the counted papers
  (`TopicRef.dropped`), suggestions use today's (`active_topics`). `GET/POST /exams/{code}/syllabus-versions`,
  `DELETE /syllabus-versions/{id}`; shared versions: `python -m app.cli.syllabus import FILE --reviewer NAME` (needs a source
  and year); built-in lists are in `data/syllabi`. Combined stats: `GET /analytics/canonical?exam=A&exam=B` (confirmed links
  only). App: `SyllabusTreeScreen` behind `AppFeatures.examProfiles`, outline builder `parseOutline`.
- Question formats (any-exam Phase 3, migrations 0045-0046, Drift v9): `questions.format` + `answer_spec`, snapshotted on
  `session_items`; `session_answers.response`. Plain formats (single_correct, assertion_reason, statement, true_false, typed_in,
  descriptive) keep today's answer columns; multiple_correct, numeric, fill_blank, match, ordering are marked from `answer_spec`
  by pure `app/domain/question_formats.py`. `Question.answer_type` set alone pulls its plain format (`@validates`). Practice
  serves spec formats only with `include_new_formats` (app: `PracticeRepository.newFormats` from the flag); mocks and offline
  packs never. Paper details: `PUT /documents/{id}/details` (stage, session, set, extra_languages, `duplicate_of_id`);
  `questions.translation_of_id`. Both are excluded from repeats and Radar, only once a person confirms
  (`paper_duplicates.py` only suggests). Answer key files: `POST /documents/{id}/answer-key[/text]`, pure `answer_key.py`, never
  overwrites. Text: `RichQuestionText` (`flutter_math_fork`, TeX + pipe tables, plain when the flag is off). Review:
  `FormatEditorCard`, `PaperDetailsScreen`. The parser doesn't set formats: wording that asks for several options ("select
  all that apply", `segmentation.MULTIPLE_CORRECT_WORDING`) gets a `possibly_multiple_correct` review flag (in
  `REVIEW_FIRST_CODES`); reviewers set the format.
- Models and counting (any-exam Phase 4, migration 0047): `question_patterns.owner_id` (NULL = shared list, else private, even on
  a shared topic); ONE rule `visible_pattern` (`app/services/patterns.py`). `PATCH /patterns/{id}`, `POST /patterns/{id}/merge`,
  `POST /patterns/from-questions`, `POST /topics/{id}/default-models`; learners change only their own. Radar names shared models
  only; the shared bank refuses private ones. Lists: `data/model_lists` (`shared_aptitude.json` = the 91 seeded models,
  `descriptive_defaults.json`). `RepeatsReport.name_suggestions` = alike questions in `MIN_PAPERS_TO_NAME` papers with no
  confirmed model (own papers). `counting_unit` session: pure `app/domain/counting.py` `unit_key`, confirmed date + shift + session
  = one; `RepeatCounts.marks`; app `byMarks`/`marksVary`, `TopicModelsScreen`. Meaning hints: see repeat analysis below.
- Mock marking and languages (any-exam Phase 6, migrations 0048-0049): sections may state `marks_wrong`, `marks_unanswered`,
  `cutoff`, `attempt_limit`, `partial`, `formats`; `exam_formats.penalty_fraction` = a share of the question's marks. Pure
  `section_marking` (`app/domain/exam_format.py`): section, then fraction, then negative mark; none stated = incomplete.
  `question_formats.partial_marks`; a partly right answer earns marks but isn't correct. `question_types` may name formats; such
  mocks need `include_new_formats`. Sessions snapshot marks, rule, limits and cutoffs. Reference list adds 10 Indic languages
  (no Urdu: RTL), fonts in `assets/fonts/noto_indic`; `ContentLanguage.known` stays en/hi, `.all` adds regional (flag only).
  `SessionItemRead.translations`, translations are never eligible on their own (`_eligible`); app `shownLanguageProvider`.
- Ladder for any exam (any-exam Phase 5, migration 0050): `app/services/ladder_exam.py` `exam_context` builds pure
  `ExamContext` (first stage, next stage, formats, options, marking, base time) from verified formats in effect or `custom_stages`.
  `allowed_formats`: a section's `formats`, else `question_types` ("choice" = single_correct, "typed" = numeric); only
  `GENERATED_FORMATS`; none = 409 `ladder_no_format`. Without `include_new_formats` (app: flag) always single_correct. Time targets
  are the server's: `time_target`, factors in `defaults.json` `ladder`. `solver_agrees` per format. `ladder.mark` uses mock scoring;
  steps snapshot marks, null = none stated. Descriptive exams: `available` false, start refused (until Phase 7).
- Written practice (any-exam Phase 7, migration 0051): exams of kind descriptive|mixed. Pure `app/domain/descriptive.py`,
  `descriptive_service.py`, `/descriptive/*`, settings in `defaults.json` `descriptive`. Five levels; marks = share of the exam's
  question marks (`exam_context`), else the default. Each question has a rubric (must add up) and a model answer, which must earn
  `model_answer_share` of its own rubric. Answers are marked twice; a gap over `disagreement_share` of the marks runs a third, the
  middle one is shown with the range. `POST /descriptive/read-photo`: the AI copies handwriting, nothing stored, learner corrects.
  Own tables, never `questions`. App `features/descriptive` behind `examProfiles`; always labelled as estimated marks.
  Real questions (migration 0052): `DescriptiveStart.source` papers = the learner's own reviewed written questions as printed (never
  the shared bank, translations, duplicates, figures), unanswered first, up to 5; marks printed, else the exam's. Rubric drafted by
  AI and reused while wording, marks and the paper's answer are unchanged (`_earlier_rubric`); the paper's answer wins over the AI's.
- JEE and NEET templates (docs/jee-neet, migration 0053): `exam_formats.conduct` = a year's mode, sessions, shifts, languages,
  references and `not_stated`, returned by `/me/exams/{code}/stages`, so a new year needs no app release. Drafts in `data/exam_formats`:
  JEE Main 2027 Paper 1, JEE Advanced 2026 Papers 1 and 2, NEET 2026 and its re-exam. Sections state page references and `numeric_rule`.
  Mocks mark by section (`section_key`), so these can publish.
- JEE and NEET syllabi (docs/jee-neet): `data/syllabi/official/{jee_main_2027,jee_advanced_2026,neet_ug_2026}.json` from the official lists,
  Subject → (Section) → Unit → Topic, no chapter level because the sources have none. `canonical_jee_neet.json` proposes Physics and
  Chemistry links; `python -m app.cli.syllabus link FILE --reviewer NAME` confirms them. App `CombinedTopicsCard` on Progress (flag).
- Answer keys and rendering (docs/jee-neet phase C, migration 0054): `questions.key_stage` provisional|final, `key_outcome`
  one|several|dropped, `accepted_positions`, `key_changed`, snapshotted on `session_items`. `PUT /questions/{id}/answer-key`; a final
  key runs `apply_final_key` (practice_service): every attempt at the question, any account, is re-marked (`result.remarked`). Dropped:
  marks to all, never practised; offline packs take `one` only. Format `integer`; numeric `decimals` = right as typed, truncated or
  rounded. `RichQuestionText` is used for options and solutions too, parses `\\ce{}` (`ceToTex`) and caches parsed text.
- Official papers (docs/jee-neet phase D, migration 0055): `app/domain/official_paper.py` reads papers printing "Question Id" headers,
  with stem and options as images: crops as printed, no text read, `external_id` on questions and options. `official_key.py` +
  `POST /documents/{id}/official-key`: keys by ID (option IDs, numbers, Dropped, "41 or 42"); may overwrite, unlike plain keys. Same ID
  in another language links `translation_of_id`. `import_checks.py`, `GET /documents/{id}/import-check`. `questions.transcript` = AI
  reading for search only, never shown (`app.cli.official_papers transcribe`). Internal tool: `/review-tool`
  (`app/tools/review_tool.html`, off in production unless `PREPLOOP_EXPOSE_REVIEW_TOOL`), `POST /questions/bulk-assign`.
- Question library (docs/jee-neet/phase-e-report.md, migration 0056, Drift v10): `library_entries`/`library_versions` over `questions`
  (origin `library`, or an editor's own imported question; learners' imports can't enter). `users.content_role` 'editor' (`python -m
  app.cli.library role EMAIL editor`) guards `/library/entries|reports`. draft -> solved by a second reviewer (key hidden until then)
  -> approved, never by the author; `library_question()` = approved and rights licensed|owned, part of `visible_question`. Corrections
  make a version and run `apply_final_key`; past draft, plain edits are refused (`_refuse_if_curated`). `/library/search`, `/library/packs`
  (delta by `seq`; an emptied chapter stays listed). Pure `app/domain/library.py`; `python -m app.cli.library calibrate`, settings in
  `defaults.json` `library`. AI-written ones never reach mocks. App `features/library` behind `examProfiles`, `LibrarySourceChip`.
- Repeat analysis by shift (docs/jee-neet/phase-f-report.md, migration 0057): apart from `/insights/repeats`, which stays pinned.
  `app/services/repeat_analysis.py`, pure `app/domain/shift_counts.py`: `GET /insights/chapters` (X of Y shifts by year and session, reviewed
  questions only, chapter = syllabus Unit via `chapter_map.py`), `/insights/shared-chapters` (confirmed links, topics named for the exam),
  `/insights/concept-hints`. Curated = `counted_curated()`. `model_proposals`: clusters of curated questions, `python -m app.cli.library
  propose EXAM`, a reviewer names and approves in `/review-tool`. `concept_hints`: AI groupings by meaning (`library hints EXAM`), own table,
  read by no count, private papers never sent; chosen over embeddings. App `ChaptersScreen` behind `examProfiles`.
- Stricter ladder (docs/jee-neet/phase-g-report.md, migration 0058): an exam with a file in `data/ladder_rules` gets its level meanings and
  formats (`rules_for`, `ExamContext.strict`); others are unchanged. Pure `app/domain/recompute.py` (SymPy through an `ast` allow-list, never
  eval), `ladder_rules.py`; `ladder_verify.verify` = recheck, then solves by level (`defaults.json` `ladder.strict`), any disagreement
  discards. Failing that, `_replace`: library question of the same chapter and level, then the learner's. Gated levels stay off per subject
  until `python -m app.cli.ladder_benchmark` passes the owner's threshold (`ladder_gates`, `subject_open`); totals only, never questions.
  Generated extreme-hard also go to `generated_reviews` (`/library/generated`, review tool); accepting makes a draft.
- Computer-based mocks (docs/jee-neet/phase-h-report.md, migration 0059, Drift v11): `conduct.cbt` = the official rules with a reference
  (`basis` when another exam's), copied to `selection.cbt`; `SessionRead.cbt`. `session_answers.marked_for_review`, `AnswerUpdate.visit`; time
  adds up. `section_key` names repeated subjects, so sections mark apart. `MockCreate.section` = one section, pro-rata time.
  `GET /practice/sessions/{id}/analysis` (`mock_analysis.py`); a percentile only from `percentile_min_accounts` first attempts, labelled,
  no ranks. App `cbt_view.dart` (part of session_screen), `domain/cbt.dart`, `MockAnalysisCard`, behind `examProfiles`.
- Honest percentile (Phase 6, migration 0067): only on the weekly fixed paper (`MockCreate.weekly`): shared-bank
  questions only (`_availability(shared_only=True)`), pools sorted by id, `weekly_seed(format, iso_week)`, so every learner
  gets the same questions; `practice_sessions.fixed_key` = week + fingerprint of the questions (`fixed_paper_key`), so only
  identical papers compare. `users.percentile_opt_in` (off; `GET/PUT /practice/percentile-settings`, Settings card): shown only
  to opted-in learners, counted among opted-in first attempts, from `percentile_min_accounts` (100); `MockAnalysis.fixed_paper`,
  `percentile_waiting`. Random mocks never get one. App: "This week's fixed paper" on the mock card (`weekly_available`).
- Snap a question (Phase 6): `POST /search/photo` (JPEG/PNG/WebP ≤ 12 MB, read in memory, EXIF-upright, grey, OCR via
  `app.state.ocr_engine`, NOTHING stored, no AI) → `SnapRead` text + `low_confidence` + matches from `RagRetriever.retrieve`
  (own pages, visible questions, synced concepts of the exam); `POST /search/match` re-searches corrected text
  (`app/services/snap_service.py`). App `features/snap` (`SnapScreen`, `/study/snap`, camera button by the Study search; picks a
  photo with `photoPickerProvider`), editable text, matches, and `SearchAnswerPanel` as "Ask from my material" (Plus).
- Current affairs (Phase 6, migration 0068 = AI task `current_affairs`): learners paste text (≤ 20 000) or choose a PDF
  (≤ 40 pages, temp file deleted); no URLs. `/ai/current-affairs/text|pdf` (Plus) → pure `app/domain/current_affairs.py`:
  parts P1..Pn (pasted text, or one per page), ≤ 60 000 chars sent (`left_out`), each card names its part and quotes it; a
  card is kept only when its quote is in that part (`dropped` says how many weren't). NOTHING stored on the server. App
  `features/current_affairs` (Revision screen action, `/study/current-affairs`): the learner approves each card → a concept
  (subject "Current affairs", topic and tag = month, `aiGeneratedTag`, quote in notes/source) + a revision card.
- Compensatory time (Phase 5): a verified format may state `conduct.compensatory_time` = {minutes_per_hour, reference}
  from the notice (pure `app/domain/compensatory.py`; `publish_problems` refuses an incomplete one; never filled in by
  PrepLoop). `MockCreate.compensatory_time` adds pro-rata minutes (rounded up) to the paper and each timed section,
  snapshotted in `selection.compensatory`; 409 `no_compensatory_rule` without one. `MockAvailability.compensatory_*`,
  `SessionRead.compensatory_minutes`. App: Profile switch (self-declared, device-only `compensatory_time`, erased on
  sign-out), shown on the mock card; nothing about it is stored on the server.
- Scale (docs/jee-neet/phase-i-report.md, migration 0060): `question_figures.sha256`; figures every learner may see get signed links
  `/api/v1/media/figures/{sha}.png` (pure `app/domain/media.py`, `services/media.py` `figure_reads`, no sign-in, public cache headers,
  `PREPLOOP_MEDIA_BASE_URL` for a CDN); app `publicFigureProvider` (no token, falls back). `attempt_events` (final|remarked) written in
  practice_service; `calibrate` reads them from `job_cursors`. Chapter list cached per process. Load test: `app.cli.load_seed`
  (test databases only) + `scripts/load_test.py` + `scripts/load_profiles`. Image runs `WEB_CONCURRENCY` processes. Acceptance:
  docs/jee-neet/acceptance.md.
- Current exam (mobile, `features/exams/application/active_exam.dart`): `activeExamProvider` = the learner's
  choice (device setting `active_exam` in `app_settings`, erased on sign-out) while it is one of
  `studyProfile.examCodes`, else the first. Imported papers, question bank, practice (requests carry
  `exam_code`), mock tests, history (plus older exam-less sessions), bookmarks, questions to revisit and repeats
  show only that exam, and so do concepts (Study list, filters) and revision cards (cards without an exam show
  everywhere); uploads and new concepts go to it (a note says so, no picker). ONE place to switch: `ExamSwitcher`
  in the desktop sidebar, or the Home app bar where there is no sidebar; its "Add or change exams" opens My exams
  (which holds the `ExamSelector` chips; Profile has no exam settings). Choosing another exam goes to Home first
  and changes the exam after `untilAnimationsSettle()` (`app/route_transitions.dart`): screens paused under a page
  must not wake up to a changed exam mid-build (Riverpod refuses). Analytics follow it too
  (`/analytics/overview?exam=`, counted by each question's exam; mocks by session exam).
- Diagnosis + readiness (global Phase 9, docs/analytics.md): the session screen sends `time_spent_ms` (shown →
  answered, ≤ 10 min, `timeOnQuestion`); `TopicStats` adds `timed_answered`/`time_spent_ms`/`last_answered_on`/
  `repeated_mistakes` (questions wrong in 2+ sessions) and the overview the overall timed totals (raw counts).
  `AnalyticsRules` adds weak reasons `repeatedMistakes` (3+) and `slow` (≥ 1.5 × own pace, 10+ timed answers) and
  `dueForRefresh` (21+ days) → plan item `refreshTopic`; every plan item lists its reasons. Progress `ReadinessCard`
  (`buildReadiness`): syllabus coverage + evidence (14-day answers, 30-day mocks, exam days), never a score or pass
  chance. Mistake reasons (migration 0065): after a wrong answer (practice at once, mocks once submitted) the learner may
  tap one of didn't know / calculation slip / misread / ran out of time / guessed (`session_answers.mistake_reason`,
  `PUT /practice/sessions/{id}/answers/{n}/mistake-reason`, only for wrong answers); analytics count them per topic
  (`TopicStats.mistake_reasons`), in total and over the last 7 days (`week_mistake_reasons`). App `MistakeReason`
  (`practice/domain/mistake_reason.dart`, fixed tips), chips on the feedback panel, top reason + tip in the weekly
  review, reasons per topic on Progress.
  Speed training: `GET /analytics/speed?exam=&own_target_seconds=` per question type (pattern): answered, right, time,
  right-but-slow (> `PREPLOOP_SPEED_SLOW_FACTOR`, 1.5, x target); target ONLY from the verified format in effect (pure
  `app/domain/speed.py`: timed section's seconds per question, else the paper's), else the learner's own (device setting
  `speed_target:<exam>`). Timed drills = practice with `per_question_seconds` (selection, `SessionRead`), a timer per
  question that stops nothing. App `SpeedCard` on Progress (`analytics/domain/speed.dart`), `_DrillTimer`.
  FSRS: operator-only offline check `python -m app.cli.fsrs_eval` over synced card reviews (pure
  `app/domain/fsrs.py`, aggregates only); the ladder stays the scheduler.
- Languages (global Phase 10): content languages are ONE reference list — `app/domain/languages.py` (code, names,
  ISO 15924 script, direction, Tesseract data, prompt name, `review_ai_text`) + the `languages` table (migration 0037)
  that `documents`/`questions`/`concepts`/`ai_explanations.language` reference (no more `en|hi` CHECKs); schemas use
  `app/schemas/language.py` `Language` (OpenAPI enum from the list). `exams.languages` = languages the paper is
  offered in (any ISO 639 code), only from the notice (`exam_formats exam --languages`); set for RRB NTPC only. App:
  `core/localization/content_language.dart` `ContentLanguage` is a code value (unknown codes kept, never turned
  into English; `contentLanguageSegments`); Settings → Language has the app language plus "Papers, syllabus and
  notes" (`AppPreferences.contentLanguage`, preselected on upload/syllabus/notes) and "AI lessons and checks"
  (`aiLanguage`); null = same as the app. Explanations follow their question's language. RTL: not needed by en/hi.
- Mastery per topic (`features/mastery`, mobile-only, no schema change): pure `masteryLevel`/`examMastery` with
  named `MasteryRules` (shown in UI): not started → learning (< 10 answers) → practising (< 60 % or flashcards
  often forgotten) → strong → mastered (25+ answers at 85 %+, marked revised); 30-day analytics window.
  `examMasteryProvider` = the current exam's syllabus topics + concept topics. Study tab: syllabus card (subjects)
  → subject card (topics with levels; also the Subject/Topic filter options) → topic card (evidence, next step,
  Practise, Add a concept prefilled via `AppRoutes.newConceptIn`, Revised chip). Topics screen shows the level.
- Syllabus + revision marks: `POST /exams/{code}/syllabus` (PDF read in the request: text layer or OCR via
  `app.state.ocr_engine`, ≤ 40 pages, temp file deleted, NOTHING saved) → pure `app/domain/syllabus.py` draft
  (headings by ":"/CAPS/Part-Section label/known subject words; bullets, numbers, comma runs, one per line) →
  learner unticks and saves via `/topics/bulk` (≤ 300). `topic_completions` (migration 0020) + `PUT
  /topics/{id}/completion`; `OwnTopicRead.completed`. Mobile: topics screen syllabus card (highlighted while
  the learner has no own topics), "x of y revised" + a checkbox per topic; Imported papers asks "Add the
  syllabus first?" before the first paper of an exam (skip remembered per exam: `syllabus_skipped:<code>`).
  No PDF: `POST /exams/{code}/syllabus/text` (typed/pasted, ≤ 20 000 chars, same parser, `read_by="typed"`).
  Each saved syllabus is a `syllabus_imports` row (migration 0021; name = PDF file name or "Typed syllabus",
  kind pdf|typed; `/topics/bulk` with `source`; `topics.syllabus_import_id`): the topics screen shows one
  section per import; `GET /exams/{code}/syllabus-imports`, `DELETE /syllabus-imports/{id}` removes it and its
  topics. Removing single topics: `POST /topics/bulk-delete` (own only; questions go back to no topic) and the
  "Select" mode.
- Question search (`question_service._text_conditions`): every word (stop words dropped, simple plural
  stem) must appear somewhere in the stem, an option, the passage, the topic or the pattern name. Mobile
  `PaperQuestionsCard` (`features/question_bank/presentation/paper_questions_card.dart`) shows the current
  exam's matching paper questions under the Study search (≥ 2 chars, 350 ms debounce) and on each concept
  page (searched by its title); "See all" opens the question bank with that text. "Search on Google" (no
  match) / "Learn more on Google" (matches; question screen app bar, searched by the stem) open
  `googleSearchUri` in the browser via `linkOpenerProvider` (`core/utils/external_links.dart`,
  url_launcher; overridden in tests). Only on tap; the privacy policy says the text goes to Google.
  No match + AI on: `QuickAnswerPanel` (before the Google button) → `POST /ai/quick-answer` (pure
  `quick_answer_prompt`/`validate_quick_answer`, own system prompt, NOTHING stored, `ai_generations` task
  `quick_answer`, migration 0022). Off until the learner taps "Ask AI" once (`quick_answers_on` device
  setting); then asked after the search stays still ~1 s (`quickAnswerSettle`); labelled "AI-generated · not
  checked"; the Study card is capped at 45 % of the screen height and scrolls.
  RAG (docs/rag-guide.md): `SearchAnswerPanel` at the top of the card → `POST /ai/search-answer`: `RagRetriever`
  (`app/services/rag_service.py`, PostgreSQL `to_tsvector('simple')`/`ts_rank_cd`, OR-prefix tsquery) over
  own pages + visible source questions + synced concepts of one exam, scoped by owner BEFORE ranking; pure
  `app/domain/rag.py` (terms, snippets, S1..Sn prompt, `validate_rag`: unknown [S#] → reject). No sources →
  found=false, no AI call. Not found → general `QuickAnswerPanel`. Task `rag_answer` (migration 0024).
  Topic lists + summaries (docs/ai.md, same endpoint): pure `app/domain/study_requests.py` recognises "10 important
  topics in X" and "summarize this pdf" by word lists. Topics: `retrieve_broad` (24 excerpts, turns between papers),
  items with `cited`, never padded, "important" = covered most by the material, never a prediction. Summary: every
  page in batches (`page_batches`, ≤ 4 × 90 000 chars, then a merge), 10-15 points; several papers → `choose_paper`
  (no AI). Tasks `study_topics`/`paper_summary` (migration 0039), nothing stored. App: `StudyAnswerView`,
  `ChoosePaperList`, `PaperSummaryScreen` (`/study/documents/:id/summary`, paper action "Summarize this paper",
  `paperSummaryProvider` kept once read); these calls wait up to 3 minutes.
- Challenge Ladder (docs/ai.md "Challenge Ladder", migration 0040): 5 AI practice questions per round on a topic, each
  harder (`plan_round`, pure `app/domain/challenge_ladder.py`, `ladder_service.py`, `/ladder/*`). Seeds = the learner's OWN
  reviewed questions only (never the shared bank); web via `AIProvider.search_web` (Claude `web_search_20250305`). Each step
  is generated by its own request and checked: schema, not a copy (95 %), unlike the session (80 %), independent solve;
  else a real paper question. Stored in `ladder_sessions`/`ladder_steps`, NEVER `questions`, so repeat counts can't change.
  Answers stay server-side until answered. App: `features/ladder` (`LadderCard` on Home under Today, `LadderScreen`,
  `LadderRun`, `LadderIcon` CustomPainter; tests set `ladderIconMotionProvider` false), consent in `ladder_ai_consent`.
  Free daily ladder (migration 0063): without Plus, `PREPLOOP_LADDER_FREE_PER_DAY` (default 1, 0 = off) ladders per UTC day,
  one round each (`ladder_sessions.free`, `LadderService._starts_free`/`free_left_today`); `LadderOverview.free_left_today`.
  Ladder sources (migration 0066): `LadderStart` takes exactly one of `topic_id`, `document_id` (one of the learner's papers),
  `all_papers` or `topic_name` (typed; web references only). Paper ladders pick 5 example questions at random
  (`pick_paper_seeds`: reviewed first, then unreviewed ones read as text; never rejected, printed-only or review-first issues),
  stored in `ladder_sessions.seed_question_ids` with `basis`, `document_id`, `unreviewed_seeds` (app says so); no web search
  for them; a stand-in real question is always a reviewed one. `LadderOverview.papers`. App: "Any topic" has Topics / My
  papers / AI only (`LadderBasis`, `AppRoutes.ladderRunOn`), opening on the first one that has something.
- PrepLoop Plus (docs/plus.md): `subscriptions` (migration 0023, one row per account, source
  test|operator|play|web, `active_until`); `GET /me/plus` (status + AI requests used this UTC month from
  `ai_generations` ok/partial vs `PREPLOOP_PLUS_AI_MONTHLY_ALLOWANCE`, default 300); free test subscriptions
  only with `PREPLOOP_PLUS_TEST_MODE` (refused in staging/prod): `POST/DELETE /me/plus/test`; operator grants
  `python -m app.cli.plus grant|revoke|show EMAIL`. Mobile `features/plus` (Profile card, `/profile/plus`,
  sidebar shortcut). AI gating: `guard_ai` → `PlusService.check_ai_allowed()` (403 `plus_required`, 429
  `ai_allowance_used`; `PREPLOOP_PLUS_REQUIRED_FOR_AI`, default true, dev-only false; tests' fixture sets it
  false, `tests/test_plus.py` turns it on); `/ai/status` `requires_plus`/`plus_active`/`ai_left_this_month`;
  app `AiStatus.needsPlus` → `PlusPrompt`. Google Play (global Phase 4, off until configured: `PREPLOOP_PLAY_*`):
  `POST /billing/play/verify` reads the token with the Play Developer API (`app/integrations/play_billing.py`,
  pure rules `app/domain/billing.py`), refuses other products/accounts, stores `play_purchases`, acknowledges,
  sets `subscriptions` source play; Pub/Sub RTDN at `/billing/play/rtdn` (Google OIDC checked, once per message);
  `billing_events` audit (token hash only), migration 0031. App: `in_app_purchase`, `features/plus/data/play_store.dart`,
  `PlayPurchaseController` (listens from app start; completes only after the server confirms). Website (migration 0061): Paytm,
  one payment = `PREPLOOP_PAYTM_PLUS_DAYS` days, no renewal; `web_payments`, pure `app/domain/paytm.py` (checksums,
  `outcome`), `web_billing_service.py`, `/billing/paytm/orders|pay|callback|webhook|refund-webhook` (refunds checked with the
  Refund Status API, full ones take the days back); Plus only on Paytm's Transaction
  Status answer for this MID, order and amount, once. Or Razorpay (migration 0062; only one of the two configured):
  pure `app/domain/razorpay.py`, `razorpay_billing_service.py` (shares `grant_days`/`take_back`), `/billing/razorpay/
  pay|callback|webhook` (webhooks need `X-Razorpay-Signature`); Plus only on the Orders API's captured payment of the
  whole amount; `web_payments.provider_order_id`. App uses `/billing/web/orders` and names `web_offer.provider`;
  `WebPaymentReturnScreen` (`/profile/plus/payment`, old `/profile/plus/paytm` kept), button only on
  web (`webPaymentsSupportedProvider`). NOT built yet: Apple payments, auto-renewal on the web, legal texts.
  See docs/plus.md.
- Suggestions (`suggestions`, migration 0019): `POST/GET /suggestions` (add/remove/change/other, 10-2000
  chars, 10/day/account); operator reads/marks with `python -m app.cli.suggestions list|mark`. Mobile
  "Suggest a feature" (Profile card, sidebar, Home shortcuts) shows each suggestion's status.
- Documents: upload → validate (magic bytes, PDFium) → `DocumentStorage` → DB-backed queue → worker
  (`app/workers/document_worker.py`, lease + SKIP LOCKED) → per-page text layer or Tesseract OCR
  (`OcrEngine`), uncertain pages flagged. pypdfium2, not PyMuPDF (AGPL). See docs/document-ingestion.md.
  Import feedback: `DocumentRead.questions_to_check` (questions with an open issue, not rejected; one grouped
  query in `read_documents`). Mobile `import_progress.dart`: `importStatusText` (waiting → reading page x of y →
  finding the questions → "Ready · 87 questions found · 9 need a look" / failed) on each paper; uploads are
  followed by `importWatcherProvider` (polls the list only while one is in progress) → `ImportNotices` in
  `DesktopFrame` shows "… is ready" with Review on any screen; `ImportsInProgress` on the Home Today card.
- Paper actions (`showPaperActions` in `documents_screen.dart`): tapping a paper offers *Solve this paper*
  (`PaperSolveScreen`, `/study/documents/:id/solve`: `paperQuestionsProvider` pages through `QuestionQuery.from`,
  pure `paper_solve.dart` = printed order without rejected, `solveKind` choice|typed|written|unreadable (options
  not read → can't be answered, says to fix it in review), marked on the device (answered questions keep their
  state; the score counts marked answers only, "n not marked" apart; figure questions get no AI check, server
  refuses them too),
  nothing saved, not practice; unreviewed questions say so; written answers → `POST /ai/questions/{id}/answer-check`
  (docs/ai.md "Answer check", task `answer_check`, migration 0028) or "Show the answer from the paper"), *Read this
  paper* (`PaperReadScreen`: `GET /documents/{id}/pages/{n}/image`, PDFium `PdfRenderer.page_png`, tap to zoom) and
  *Review and correct questions* (the review screen). The "paper is ready" notice hides after 3 s (`persist: false`).
- Start options + topic lessons/checks (docs/ai.md "Topic lesson"/"Topic quiz"), HIDDEN behind
  `AppFeatures.learnStart` (off: card, topic-card buttons and `/learn/*` routes all hidden) until Plus can be
  bought: Home `StartOptionsCard` (`features/learn`) offers learn a topic (AI lesson), test my knowledge (AI
  quiz) and import a paper (no AI). Topic = syllabus topic or typed (`pickTopic`); topic cards have Learn /
  Test me. `POST /ai/topic-lesson` and `/ai/topic-quiz` (pure `validate_lesson`/`validate_generated`,
  `TOPIC_SYSTEM`; tasks `topic_lesson`/`topic_quiz`, migration 0027): NOTHING stored; quiz needs
  `MIN_QUIZ_QUESTIONS` (3) usable questions, marked on the device with `QuizRules` (shown in UI; < 3 → no
  verdict), each question labelled AI with an answer-key caveat; never counts toward practice/analytics/mastery.
  A lesson saved as a concept (only if `confident`) carries tag `aiGeneratedTag` ("ai-generated"; never editable:
  the form hides it and `LocalConceptsRepository.update` keeps it), an AI source
  and a first-line label; the concept page shows the AI badge and RAG treats such concepts as unchecked.
- Reading any paper with AI (docs/ai.md "Read a paper"): learner taps "Read with AI" on the review screen (`AiReadCard`,
  polls the parse summary) → `POST /ai/documents/{id}/read` queues `documents.ai_read_status`; the worker
  (`AiPaperReader`, also in `run_once`) sends 3 page images + text per request (`AIProvider.complete_json(images=)`),
  pure `app/domain/ai_reading.py` validates and compares each question with its page text (mismatch / scan →
  review issues `ai_text_mismatch`/`ai_read_unchecked`); `questions.extracted_by` rules|ai (migration 0025).
- Q&A notes (written questions, migration 0026): `answer_type` choice|typed|written, `questions.model_answer`
  (only written; CHECK). When the MCQ segmenter finds mostly option-less questions, the pure
  `app/domain/qa_notes.py` reads "Answer:"-labelled or numbered Q&A (page furniture dropped, two-sentence
  questions kept whole, unclear starts → `ambiguous_boundary`) and `SegmentationService._save_written` stores
  them; the AI reader returns `written_answer` too. Written questions never enter practice/mocks (eligibility
  needs options or a typed answer); the review screen's `WrittenFlashcardsCard` turns verified ones into revision
  cards (back = written answer). Bulk "verify clean" skips open `REVIEW_FIRST_CODES` (AI mismatch/scan,
  unreadable text). RAG answers have two parts: `answer` (cited, from the material) + `simple` (AI, plain words).
- Exam formats as versions (global Phase 5, migration 0032): `exam_formats.status` draft|verified|retired,
  effective dates, `supersedes_id`, `question_types`, `sectional_timing`, `reviewed_by`; mocks use only verified
  formats in effect today; drafts never leave the operator tool `python -m app.cli.exam_formats`
  (import/check/publish/retire/list, and `exam` to add or describe catalog exams: country, authority, aliases).
  Publishing is refused while pure `format_problems`/`config_problems` find a missing or inconsistent fact.
- Canonical topics (global Phase 6, migration 0034): `taxonomy_nodes`/`taxonomy_labels`/`topic_taxonomy_links`,
  seeded 1:1 from the shared topics (confirmed); learners' own topics get a suggested link only on an exact
  normalized name match (`app/domain/taxonomy.py`), confirmed or rejected by the learner
  (`PUT /topics/{id}/canonical`, topics screen). Only confirmed links count: mock sections match questions via the
  canonical subject too (`subject_labels_by_topic`). See docs/question-bank.md.
- Question bank: worker runs the pure segmenter (`app/domain/segmentation.py`) after extraction →
  `questions`/`question_options`/`passages`/`question_issues`; review via PATCH (verify blocked while
  content issues are open); re-runs keep verified/rejected questions; `exam_formats` rows only with a
  recorded official source; topic keywords only suggest. Passage openers without a stated range link
  the next question(s) and flag them `passage_range_unclear`; answer keys accept an `Ans.`/`उत्तर`
  label after each number (and the Hindi `उत्तर कुंजी` heading, which `\b` could not end). OCR pages
  get the two-column check from Tesseract's word boxes (`OcrResult.lines`). When the rules leave a
  paper unreadable (`suggest_ai_read`), `documents.ai_read_suggested` (migration 0069) makes the app
  offer "Read with AI" on the review screen. See docs/question-bank.md.
- Question history (global Phase 2): append-only `question_revisions` (migration 0030; snapshots of wording + answer;
  `extracted`/`generated`/`baseline`/`edited`), written at every creation path and by `PATCH /questions/{id}`;
  `QuestionRead.answer_origin` (paper|reviewer|ai|none) + `paper_answer` (from the extracted snapshot);
  `GET /questions/{id}/revisions`; app: answer origin line, "not an official answer key" note, Edit history.
  See docs/question-bank.md.
- Figures: after segmentation the worker reads page layouts with PDFium (`app/services/page_layout.py`) and
  the pure `app/domain/figures.py` assigns figure crops (stem / option / `original` = question as printed)
  to questions → `question_figures` (PNG in Postgres), served by `GET /questions/{id}/figures/{fid}`; mobile
  shows them as printed (`QuestionFigureView`, bytes via Dio for auth). Questions with figures are practice-
  eligible. Topics: keyword rules store a reason (`topic_suggestion_reason`); optional per-paper AI step
  (`POST /ai/documents/{id}/topic-suggestions`) for the rest; `POST /documents/{id}/topics/accept` bulk-confirms.
  Maths that doesn't read as printed (Mathematical Alphanumeric/Private Use characters the fonts can't draw, or 2+
  lines of the stem that are only formula pieces like an exponent: pure `text_quality.math_layout_problems`) counts
  as unreadable: an `original` crop + `unreadable_text` issue; text kept as found. App `PrintedOrText`
  (`figure_view.dart`): a question with an `original` crop shows that image instead of its text in practice, mocks
  and Solve ("Show the text as read"); review shows the image with "Edit the question text".
- Repeated models (the product's core insight): `question_patterns` (named question types under topics,
  seeded in migration 0010) suggested by keyword rules within the topic, confirmed like topics; paper
  date/shift suggested from filename/first page (`app/domain/paper_date.py`), confirmed via
  `PUT /documents/{id}/paper-date`; `GET /insights/repeats` counts reviewed topics/patterns per paper and
  confirmed year (unreviewed apart) + wording-similarity groups (`app/domain/similarity.py`: numbers masked;
  a second pass masks capitalised names, and a character 4-gram pass catches OCR damage). Counts also carry
  `last_seen_year` and `in_recent_papers` (of the 3 most recent dated papers; facts, never predictions).
  AI pattern suggestions (`POST /ai/documents/{id}/pattern-suggestions`, migration 0070) pick from each
  topic's own list; `pattern_suggested_by` = keywords|ai, so no-match questions are not re-asked.
  Mobile `features/insights` (Practice tab → Repeated models; `RepeatRules` shown in UI). See docs/insights.md.
  "Not repeated" (same screen, Repeated / Not repeated switch): `RepeatsReport.not_repeated` (exam only) =
  `not_seen` (visible syllabus topics with no confirmed/suggested question in the counted papers),
  `patterns_not_seen` (types of topics that did appear) and `questions_without_topic` (some may belong to unseen
  topics); the app adds topics in exactly one paper (`seenOnce`). Always labelled "not a prediction".
- Repeat Radar: opt-in (`users.radar_opt_in`) pooling of confirmed topic/pattern counts per confirmed exam
  shift across accounts, read live; pure `app/domain/radar.py` publishes a shift only with >= 2 accounts and a
  count only when >= 2 accounts agree. `GET /radar`, `GET/PUT /radar/settings`; mobile "All learners" view +
  `RadarSharingCard` (Profile). Response-sheet score checker NOT built yet (needs a real sheet sample).
- Practice (`app/services/practice_service.py`, pure `app/domain/scoring.py`): server-side sessions with
  per-item snapshots; mock timer = server `deadline_at`, expiry auto-submits lazily; answers carry
  `client_seq` (highest wins), submit idempotent; Decimal scoring with explanations. Mobile queues every
  answer in Drift `pending_answers` (schema v3; v6 adds typed answers) and replays it. Typed-in (TITA) questions:
  `answer_type`/`typed_answer`, pure `app/domain/typed_answers.py` (numbers by value), practice only (mocks exclude
  them). Offline practice: `GET /practice/offline-pack` (verified, no figures, answers included) saved in Drift
  `offline_questions` (schema v7); without a connection practice starts from it as a local session
  (`offline_sessions`, client UUID, device marking = preview) and is uploaded via
  `POST /practice/offline-sessions` (idempotent by `client_id`, server re-marks, `submit_reason="offline"`).
  Mocks stay online. See docs/practice.md.
- Accounts (Phase 10): own email+password — Argon2id, 15-min HS256 access JWT (`PREPLOOP_AUTH_SECRET`,
  required in staging/prod), rotating SHA-256-stored refresh tokens with family reuse detection
  (`app/core/security.py`, `app/services/auth_service.py`). Every learner router requires `CurrentUser`
  (`app/api/deps.py`) AND every service takes the owner id and scopes every query (other accounts → 404).
  First account claims pre-account (owner NULL) rows. Mobile: `flutter_secure_storage`, `AuthInterceptor`
  (single refresh + one retry via a separate client), sign-in gate in `appRedirect`.
  Signed-in devices (global Phase 1): a device = a refresh-token family; `refresh_tokens.platform` (migration
  0029; kind only, no device name); access tokens carry `sid` and `get_current_user` refuses a revoked family at
  once; `GET /auth/sessions`, `DELETE /auth/sessions/{id}`, `POST /auth/sessions/sign-out-others`; app Profile →
  "Signed-in devices" (`features/auth/presentation/devices_screen.dart`). Export/delete coverage:
  `app/services/account_data.py` classifies every table; `tests/test_account_data.py` fails on a new one.
- Account recovery (Phase 11): emailed 6-digit codes (`account_codes`, HMAC-stored, 15 min, 5 tries) for
  password reset (no enumeration; emails sent in background; reset revokes all sessions) and email
  verification. Email via `EmailSender` (`app/integrations/email.py`): SMTP (stdlib) or dev file outbox.
  Rate limits: `RateLimiter` protocol, `PostgresRateLimiter` (shared) in staging/prod. Staging/prod settings
  refuse to start without auth secret, postgres limits and TLS SMTP. Metrics: `/api/v1/metrics` (token).
- Sync (Phase 10): server `sync_items` per account (strict per-entity schemas, `sync_seq` cursor, LWW,
  tombstones win, per-account advisory lock). Global Phase 3: changes carry `base_seq`; a stale note edit is a
  conflict (server keeps its version, returns it; the device keeps its text as a note tagged `sync-conflict`),
  card reviews are append-only, the rest stays LWW; `concepts.server_seq` (Drift v8). docs/accounts-sync.md. Device: repositories call `db.markDirty(entity, id)` in the
  same transaction; `SyncEngine` pushes current state of outbox ids (versioned clear), pulls all pages and
  applies in one deferred-FK transaction skipping pending records. Switching account erases device data.
  See docs/accounts-sync.md.
- AI (optional; off without `PREPLOOP_AI_API_KEY`): server-only `AIProvider` (`app/integrations/ai.py`,
  Anthropic SDK, default `claude-haiku-5-5`; `FakeAIProvider` in tests). Prompts/schemas/validation are pure
  (`app/domain/ai_content.py`, versioned `PROMPT_VERSION`, now `p13`: explanation and solution prompts ask
  for a structured walkthrough). AI questions = `origin=ai` rows with provenance
  (CHECK), unverified; AI explanations in `ai_explanations` (draft→approved), never in `questions.explanation`;
  every call logged in `ai_generations` without text. Practice uses AI only with `include_ai`; mocks never.
  On-demand solutions: `POST /ai/questions/{id}/solution` (style standard|simple; verified source question
  with an answer, no figure; NOTHING stored, task `solution`, migration 0071; labelled unchecked in the app).
  Paper/notes/search text goes into prompts as `<material>` blocks (`app/domain/untrusted.py`) and every system
  prompt says it is data, never instructions; the general system prompt names no exam (`tests/test_prompt_injection.py`).
  See docs/ai.md.
- Analytics: `GET /api/v1/analytics/overview?timezone=<IANA>` returns RAW counts only (days bucketed in
  PostgreSQL with `timezone(zone, answered_at)`; mock answers count only once submitted). Mobile decides
  accuracy/"weak" with named `AnalyticsRules` (shown in UI) and builds the daily plan with the pure
  `buildStudyPlan` (no AI; every item has a reason). Charts are plain widgets. See docs/analytics.md.
- Home = one "Today" card (`_TodayCard` in `home_screen.dart`, built on `MomentumCard(top:)`): task count + exam
  countdown, the `buildStudyPlan` items (on a surface panel), the time budget, "Practise questions" / "Import a
  paper" when nothing is planned, then focus minutes, streak and "Start a focus session"; then weak topics and
  shortcuts. `AppFeatures.examProfiles` (all the any-exam/JEE-NEET work) is ON since Phase 5 (`--dart-define=
  EXAM_PROFILES=false` hides it; tests about the hidden state override it off). Hidden features: `AppFeatures`
  (`app/app_features.dart`, `appFeaturesProvider`) — `repeatRadar`
  (Repeated models "All learners" + Profile sharing card) and `quotes` (Home + focus-done dialog) are off until
  there are enough learners; tests turn them on with an override.
- Motivation + focus (`features/focus`, device-only, no schema change): Home `MomentumCard` (streak, today's focus
  minutes vs `dailyStudyMinutes` ring, today's answered/reviewed counts, "Start a focus session") + `QuoteCard`
  (curated, well-attributed quotes, EN+HI, one per day, "Another"). Pure `focus.dart`: `currentStreak` over real
  activity days (practice answers from analytics, card reviews, focus log; today stays open; one rest day per 7
  days), `FocusSession`. `focusProvider` (session in `app_settings` `focus_session`, survives reloads) and
  `focusLogProvider` (minutes per day, `focus_log`, 120 days). `FocusBar` sits above every screen in `DesktopFrame`
  (dialogs via the router's navigator key); time up (or ended early after ≥ 5 min, `RecallRules`) → minutes logged +
  `FocusDoneDialog`, which offers a recall check (`recall_check.dart`: write key points from memory, compare with
  the material, rate almost all/most/half/little → advice; "Save as a concept" opens the form with the notes via
  `ConceptPrefill` route extra). Only the count is kept (`recall_log`, shown on the Home card). Healthy-habit design:
  no guilt messages, no punishing streaks; every number is real.
- Weekly review (`features/weekly_review`, device-only, no schema change; `/progress/week`, Progress app bar,
  sidebar, Home prompt when `reviewDue`: activity this week and no review saved in 7 days): pure
  `buildWeeklyReview` = last 7 days (today included) vs the 7 before, from focus log, recall log, card reviews,
  activity days and analytics `daily` (answers null offline, never 0); next week = top 3 weak topics (Practise) +
  cards due in 7 days; reflection ("went well" / "do differently") in `app_settings` `weekly_reflections` (12
  kept), last plan shown next time. Sign-out erases focus/recall/reflection keys with the other learner data.
- Revision (device-only, Drift v4 `revision_cards`/`card_reviews`): pure `RevisionScheduler` with a stored
  ladder (`revision_day_offsets`, default 1/4/7 days after adding) and Good/Easy/Hard/Forgot adaptation;
  concept cards read the live concept, question cards snapshot verified source questions only.
  Wrong answers: practice (on each answer) and mocks (on submit) add the questions answered wrong as cards
  (`SessionController._reviseWrong`, reason `incorrect_answer`, each question once), unless the learner switched it
  off (Revision screen; device setting `revision_add_wrong`); "Solve this paper" adds only when asked.
  Reminders: `ReminderController` keeps ONE daily notification (fixed id) in sync via a plan fingerprint;
  `ReminderScheduler` wraps flutter_local_notifications (inexact alarms). See docs/revision.md.
- See docs/database.md for schemas, migration workflows and the designed (not implemented) sync rules.
- Shared bank (`app/services/shared_bank.py`, migration 0017): the operator publishes a reviewed paper with
  `python -m app.cli.shared_bank publish <id> --rights ... --source ...` (rights basis + source required by a
  CHECK; refused while verified questions use private topics). ONE rule `visible_question()` = own questions OR
  verified source questions of shared papers; used by practice (`include_shared`, default on), mocks, question
  read (`read_only`, `shared_source`; publisher file name hidden), figures, history, repeats (`scope=mine|shared|all`).
  Edits/reports/bookmarks stay owner-only. Mobile: "Shared bank" labels, read-only question view, Repeats
  "Shared bank" view. `POST /documents/{id}/questions/verify-clean` verifies questions needing no review.
  See docs/shared-bank.md. Starter papers (docs/starter-papers.md): `python -m app.cli.starter_papers
  import|status|publish FOLDER` (folder of official PDFs + `manifest.json` with operator, exam, source, rights,
  optional date/shift; imports into the operator account, skips same-content files, publishes only reviewed
  papers). `GET /insights/shared-bank` = papers + verified questions per exam → mobile `sharedBankProvider`:
  Home "Starter papers" card (while the learner has no own papers; Practise / Topics that repeat →
  `AppRoutes.repeatsShared`), Repeated models empty state button, paper counts on the exam chips.
  Content governance + starter check (global Phase 7, migration 0035): `content_rights` per shared paper (basis,
  holder, permitted uses practice|diagnostic, territory, attribution, decided by), `content_reports` (learners
  report shared content; app flag button), `audit_events`; operator `python -m app.cli.content`
  (reports/resolve/takedown/audit). Starter check = `diagnostic` session from shared questions whose rights allow
  it (`/practice/starter-check`, Home starter card); none until the operator publishes such papers.
- Sample papers (migration 0064): two made-up papers by PrepLoop (`services/api/data/sample_papers`, JSON source +
  PDFs from `scripts/make_sample_papers.py`, same question types in both so repeats show), added to the current exam
  through the normal import by `POST /documents/samples` (once per exam, by content); `documents.is_sample`, labelled
  in the app ("Sample · made up…"), never in Radar (`radar_service`) or the shared bank (`publish` refuses). App:
  "Try sample papers" on the empty Imported papers screen (`_SampleOffer`, `DocumentList.addSamples`).
- Official paper pages: `services/api/data/paper_sources/paper_sources.json` (per exam code: title, https url, publisher,
  offers, checked_on, checked_by; pure `app/domain/paper_sources.py` refuses anything else), public
  `GET /exams/{code}/paper-sources`. App: "Get papers" on Imported papers (only when listed) opens them in the browser;
  PrepLoop never fetches them. Only pages a person opened and checked are listed (JEE Advanced so far).
- Legal/privacy guards: sign-up requires `confirms_minimum_age` (Literal[True]; `MINIMUM_AGE = 18`
  in `app/schemas/auth.py`, mobile `minimumAge`), stored as `users.age_confirmed_at` (migration 0016).
  The web app loads nothing from Google: Roboto is bundled, builds use `--no-web-resources-cdn`, and
  `web/flutter_bootstrap.js` points `fontFallbackBaseUrl` at the app (missing glyphs show as boxes).
  No analytics/session replay; emails are transactional only. Keep it that way (privacy policy says so).
- Accessibility (Phase 7, docs/accessibility.md): `test/a11y/` checks labelled and large-enough tap targets, contrast
  (light and dark) and 2× text on the tabs and the main screens; selectable question text keeps a 48 px minimum; with the
  device's "remove animations" on, pages open without a transition (`AppTheme.noTransitions`, applied in `app.dart`).
- Errors: backend returns `{"error": {"code","message","request_id","details"}}`; mobile maps Dio errors to
  sealed `AppFailure` types in repositories. Widgets never see Dio types.
- Config: backend env vars prefixed `PREPLOOP_`; mobile build-time `--dart-define` (`API_BASE_URL`, `FLAVOR`,
  `APP_NAME`). Non-development mobile builds require https. Production backend rejects wildcard/regex CORS.
- Every response carries `X-Request-ID`; logs are JSON lines with request_id.

## Coding conventions
- Dart: `dart format` page width 100 (set in analysis_options.yaml); strict-casts/raw-types; no hardcoded
  user-facing strings — add keys to `lib/core/localization/arb/app_en.arb` **and** `app_hi.arb`.
- Shared UI lives in `lib/core/widgets/` and theme tokens in `lib/app/theme/` (use `AppSpacing`).
- No DB queries, scheduling rules, scoring or AI calls inside widgets.
- Mobile errors: log with `logError` (`core/utils/app_log.dart`), never user content. Generated code
  (`*.g.dart`, l10n) is committed; regenerate with `dart run build_runner build` / `flutter gen-l10n`.
- Widget tests that pump the app use `testAppWidgets` (test/helpers/pump_app.dart), not `testWidgets`.
- Backend validation limits must match mobile `ConceptRules` (same normalisation both sides).
- Extracted/parsed text is stored as found (whitespace + NFC only); uncertainty → review flags with
  reason codes, never silent correction. Test PDFs are generated (tests/pdf_factory.py), never real papers.
- Every question shows its origin (source PDF vs AI). Exam patterns/counts/marking come only from
  `exam_formats` (verified, sourced) — never hard-code them in code or UI.
- Mobile app tests get `FakeQuestionsRepository`, `FakePracticeRepository`, `FakeReminderScheduler`,
  `FakeAnalyticsRepository` (timezone fixed to Asia/Kolkata), `FakeAiRepository` (AI off), and start
  signed in (`testSession`, `FakeAuthApi`, `FakeTokenStore`, `FakeSyncServer`, auto-sync off) by default
  (`pumpPrepLoopApp(questions: ..., practice: ..., clockOverride: ...)`).
- Mobile time: read "now" from `clockProvider`; date-only values use `CalendarDate` (never `DateTime`).
- New ARB keys go in both files; `arb_parity_test.dart` fails otherwise. Hindi-capable text needs no
  per-widget font: the theme's `fontFamilyFallback` covers Devanagari.
- Python: ruff (format + lint), mypy strict, type hints everywhere, line length 100.
- Small, reviewable commits. Inspect files before modifying. Don't upgrade unrelated packages.
- Before adding a package: state its purpose, check compatibility and licence.

## Commands (Windows PowerShell, from repo root)
```powershell
.\scripts\setup.ps1          # one-time: venv + lock-file install, alembic upgrade, pub get, l10n, build_runner
.\scripts\dev-api.ps1        # API on http://127.0.0.1:8000  (docs: /docs)
.\scripts\dev-mobile.ps1     # Flutter on Chrome (cross-origin isolated); -Device emulator-5554 for Android
.\scripts\check.ps1          # ruff, mypy, pytest (real Postgres), alembic check, dart format, analyze, test
.\scripts\export-openapi.ps1 # refresh contracts/openapi/openapi.json after API changes
python scripts\serve_web.py  # serve apps/mobile/build/web with COOP/COEP headers on :8080 (--lan: phones on Wi-Fi; add origin to PREPLOOP_CORS_ORIGINS)
docker compose -f infra/docker-compose.yml up --build   # full stack + Mailpit (needs Docker; copy infra/compose.env.example)
services\api\.venv\Scripts\python.exe scripts\generate_app_icons.py  # launcher icons (Android/iOS/web)
cd apps\mobile; flutter build appbundle --release --dart-define=FLAVOR=production --dart-define=API_BASE_URL=https://...
cd services\api; .\.venv\Scripts\python.exe -m app.workers.document_worker  # standalone worker
python scripts\export_exam_data.py   # refresh the app's exam data after changing data/exam_templates
python website\build.py --out website\_site   # public website (GitHub Pages: .github/workflows/pages.yml)
# Production backend: infra/production (VPS + docker compose + Caddy); steps in docs/deployment.md
powershell -ExecutionPolicy Bypass -File scripts\tunnel.ps1   # public test tunnel to the PC API (updates deploy/public-api-url)
```
Toolchain locations on the dev machine: Flutter SDK `D:\dev\flutter` (on user PATH), Python 3.12 (winget),
backend venv `services/api/.venv`, PostgreSQL 17 Windows service `postgresql-x64-17` (port 5432; role
`preploop`, DBs `preploop` + `preploop_test`; URLs in gitignored `services/api/.env`; superuser password in
`%USERPROFILE%\.preploop\postgres-superuser.txt`), Tesseract 5.4 at `C:\Program Files\Tesseract-OCR`
with eng+hin data in `%USERPROFILE%\.preploop\tessdata` (configured in `services/api/.env`).
Shells opened before installation need a restart for PATH.
Docker and the Android SDK are NOT installed locally: CI (GitHub Actions, `.github/workflows/ci.yml`) builds the
image, validates compose and builds the Android APK; `device-tests.yml` (manual) runs integration tests on an
emulator. Release/deployment steps: docs/release.md, docs/deployment.md.

## Security rules
- Never commit secrets, `.env`, signing keys, service-account files, local DBs or uploads (.gitignore covers these).
- Provider API keys live only on the server. The mobile app embeds no secrets.
- Don't log tokens, passwords, document content or unnecessary personal data (request log records path only, no query).
- Enforce ownership at the service/repository boundary once accounts exist; never trust filenames/paths as auth.
- Production: HTTPS only, explicit CORS origins, interactive docs disabled, migrations (never create_all).

## Current phase: Phase 11 complete → release candidate (operator steps in docs/release.md)
Known limitations right now:
- Android SDK / Android Studio not installed locally. CI builds the Android APK, and the device-tests workflow
  ran `integration_test/` green on an Android 14 emulator (secure storage, on-disk DB, onboarding flow).
  Not yet verified on a physical phone: notifications, PDF picker, R8. iOS needs macOS + Xcode.
- Visual Studio C++ workload not installed → Windows desktop target unavailable (not a product target anyway).
- Web: the Claude desktop browser pane can't fetch from web workers, so Drift's web DB never opens there
  (app shows first-run onboarding after a 3 s timeout; concept list stays loading). Server-backed screens
  (documents, question review) work there. Verify web persistence in Chrome/Edge. Native is unaffected.
- Not deployed yet. Chosen: website + web app on GitHub Pages (`pages.yml`; the owner must enable Pages; the web
  app is built only once `API_BASE_URL` is set) and the backend on a small VPS (`infra/production`, see
  docs/deployment.md). GitHub Pages sends no COOP/COEP headers, so the web app's Drift uses its non-OPFS fallback.
  Docker image/compose and the Android build are verified only by CI (no Docker/Android SDK locally).
- Accounts: unverified emails can still use the app. The device list shows only the kind of device and dates.
- Legal texts are DRAFTS with [placeholders] (operator, contact, processors, retention, law, minimum age).
- Launcher icon/splash are provisional (generated). Application id is `online.preploop.app`, derived
  from the operator's domain (preploop.online); it can't be changed after the first Play upload. R8 shrinking is off until verified on a device.
- Sync keeps both versions of a note edited on two devices (no field merge); cards, profile and settings are
  last-writer-wins. Documents and the question bank are
  server-only. Practice works offline from the saved pack (questions with figures excluded; AI explanations,
  bookmarks and reports need the server); mock tests need a connection. Signing out erases unsent offline sessions.
- The old `/api/v1/concepts` REST API is a separate server store (deprecated); the app syncs concepts via `/sync`.
- Verified exam formats: SSC CHSL 2026 Tier-I (migration 0003) and SSC CGL 2026 Tier-I (migration 0018, F. No.
  HQ-C11018/1/2026-C-1 para 13.8). CGL mocks enforce its 15-minute sectional timers (global Phase 5, migration
  0033, `app/domain/sections.py`): sections in order, each with its own timer, finishable early, no way back.
  RRB NTPC (global Phase 10, CEN 06/2026 + 07/2026): four DRAFT formats in `services/api/data/exam_formats/`
  (Graduate/Under Graduate × 1st/2nd stage CBT; 90 min, 100 or 120 questions, −1/3, section split "only
  indicative" → `exam_formats.section_counts_indicative`, shown on the mock), published only by a named reviewer;
  migration 0038 adds its authority, 15 languages, the "Mathematics" alias of Quantitative Aptitude and the
  notice's missing syllabus topics (RRB_NTPC only). **Every other catalog exam has none** — add only after verifying the
  current official notice (record source in a migration). Without a format: practice, repeats and Radar work;
  timed mocks and count checks don't. A format that leaves out any scoring fact (pure
  `app/domain/exam_format.py` `format_problems()`) is listed as incomplete and can't start a mock (`422
  format_incomplete`); nothing is filled in with a default.
- Question types: multiple-choice, typed-in (TITA), written (Q&A notes, revised as flashcards; not practised
  or marked) and the any-exam formats (multi-select with partial marks, numeric, match, ordering; set by reviewers). Unnumbered Q&A questions are
  numbered in order by PrepLoop.
  Catalog exams other than SSC/banking/railways start with no shared topics (learners add their own or use
  the AI draft). Own exams/topics never join the Radar.
- Figures are found automatically only from PDF vector/image objects; for scans a reviewer marks them on the page
  (global Phase 8: `POST /questions/{id}/figures`, review screen "Mark a figure on the page"). Pages record their
  script and are flagged `two_columns` / `devanagari_in_english_document` (`app/domain/page_analysis.py`).
  Without a reviewer's mark: scanned papers (one image per page), multi-column
  and rotated pages give no crops (flagged `figures_not_extracted`; reviewer uses the source page).
  Topic rules suggested 83/100 on one sample CHSL paper (coverage, not validated accuracy).
- Repeats count the learner's own papers, or the shared bank (empty until the operator publishes papers it has
  the right to share); the app flags samples under 5 papers (`RepeatRules.reliablePapers`). Pattern list is a
  starter set (41/100 sample questions got a pattern); similarity is wording-only. Shared questions can't be
  bookmarked; deleting the operator account would empty the shared bank (use a dedicated account).
  Radar shows nothing until 2 opted-in learners review the same shift (confirmed date + shift).
- Segmenter limits: passages without a stated question range aren't detected (unless a "Question" line
  follows them, as in solutions papers); answer keys are read as
  `1-(3)` pairs or tables (number rows + answer rows, one cell per line, "1 | b"); a table row whose counts
  differ is reported (`answer_key_unmatched`), never shifted; keys numbered per section stay ambiguous;
  bilingual papers keep only the first language's options (rest in issue detail).
  Issue details are English (labels are localised).
- Rate limits are shared via Postgres only when `PREPLOOP_RATE_LIMIT_BACKEND=postgres` (required in staging/prod);
  metrics are per process; PDFs live on a shared volume (no S3 adapter yet); no malware scanning.
- Hindi OCR quality depends on scan quality; low-confidence pages are flagged, never corrected.
- Mock tests need enough *verified* questions per section (CHSL: 25 × 4); with only a few reviewed papers
  the hub shows the shortfall (the shared bank counts toward it). Mocks never use AI questions (by design).
- AI: only a small sample of the topic and summary prompts has been run on the real model (English and Hindi, made-up
  text); answer/Hindi quality on real papers, latency and cost are unmeasured.
  AI rate limit is per process. Review Anthropic's data-retention terms before production use.
- Practice has no analytics UI beyond the session summary (Phase 8); no resume-list of unfinished sessions
  other than history.
- Reminder notifications are implemented but **never run on a device** (no Android SDK / macOS): delivery,
  permission dialogs, boot receiver, desugaring and the Gradle build are unverified. Web/desktop: unsupported
  (UI says so). A timezone change while the app stays closed keeps the old zone until the next open.
- The web preview pane can't open Drift, so revision/sync can't be tried there. Secure storage and sync
  between two real devices are unverified (no devices).
- Analytics/plan need the server for practice data; offline they show device revision only (UI says so).
  Weak-topic thresholds (10 answers, 60 %, 5 reviews, 40 % forgotten) are product choices, not validated research.
- No typed Dart API client generated yet (hand-written DTO parsing per feature). CI branch protection must be
  enabled by the repo owner.
- Hindi strings were written without native-speaker review.
- Starlette 1.7 warns that `httpx` for TestClient is deprecated in favour of `httpx2`; deferred until vetted.
- Locally PostgreSQL is a native install; docker-compose exists for a full stack where Docker is available.

## Post-release backlog (not scheduled)
- Verify on devices (docs/release.md §3): notifications, secure storage, PDF picker, Hindi, offline sync, R8.
- S3-compatible `DocumentStorage`; malware scanning if originals become downloadable.
- Field-level sync merge for notes (today both versions are kept).
- Verified SSC CGL exam format (from the current official notice, source recorded).
- Native-speaker review of Hindi strings; typed Dart API client from `contracts/openapi`.
- Opt-in server error reporting (documented in the privacy policy before enabling).
