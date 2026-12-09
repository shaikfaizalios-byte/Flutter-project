# Repeated models across papers

The point of PrepLoop: from several years of previous papers, show which topics and which kinds of
question (**patterns**, or "models") keep coming back, so a learner doesn't skip them.

## Where the numbers come from

Only from papers **this account imported**. PrepLoop ships no papers. Every number states its basis
("Based on 12 of your papers (2019–2024)"), and:

| Rule | Why |
|---|---|
| Only source questions, never AI-generated ones; rejected questions excluded | Counts describe real papers |
| Headline counts use **reviewed** classifications: topic confirmed (and pattern confirmed, for pattern counts) | Suggestions are never presented as facts |
| Unreviewed suggestions are shown separately ("+3 not yet reviewed") | The learner sees what is still unchecked |
| Year breakdowns use **confirmed** paper dates only; undated papers are counted overall and listed as undated | No guessed years in trends |
| "Seen in most papers" = present in at least 50 % of the papers, once there are 3 or more (`RepeatRules`, shown in the app) | A named product rule, not research |

`GET /api/v1/insights/repeats?exam=SSC_CHSL` (`app/services/insights_service.py`) returns papers basis, per
topic and per pattern: questions, distinct papers and per-year counts (confirmed), unreviewed counts, and
confirmed questions without a pattern. Sorted by papers, then questions. Each count also carries
`last_seen_year` (the most recent confirmed year it appeared in) and `in_recent_papers` (how many of the
3 most recent confirmed-dated papers it appeared in; null when the report has fewer than 3 dated papers).
Both are facts about the past, never predictions.

## Patterns (question types)

`question_patterns` (topic, name, keywords) is taxonomy data under topics, seeded in migration 0010 with a
starter list (e.g. Venn diagrams → *Relationship between classes*, *Reading a given diagram*; Percentage →
*Income, expenditure and savings*, …). Topics whose questions can't be told apart by wording (Syllogism,
Reading Comprehension, most of General Awareness) have none. Edit the list with migrations or SQL.

- **Suggested** by the same keyword scoring as topics (`suggest_pattern`), only within the question's
  topic; ties and no match leave it empty. The reason is stored (`pattern_suggestion_reason`). Matching
  ignores spaces around hyphens, because PDF text often reads "letter -cluster".
- **Suggested by AI**, optionally: `POST /ai/documents/{id}/pattern-suggestions` mirrors the paper
  topic suggestions — questions with a topic but no pattern are sent in batches of 20, and the model
  must pick a name from *that topic's own* pattern list; anything else is ignored (questions the AI
  found nothing for are not sent again; `pattern_suggested_by = ai`).
- Re-suggested when the topic or stem changes, after the AI topic step, and on re-parse (reviewed
  questions only gain a suggestion; a confirmed pattern is never touched).
- **Confirmed** by approving the question, by choosing it in review (`PATCH pattern_id`, must belong to
  the topic; also confirms a suggested topic), or with the paper's *Accept all suggestions*.
- Practice can be limited to a pattern (`pattern_id`); the report has a *Practise* button per pattern.
  Practice uses reviewed (verified) questions only, as everywhere else.

## Worded-alike groups

`app/domain/similarity.py` compares stems within a topic (or subject when there is no topic): case and
Unicode folded, **numbers masked**, punctuation dropped, cosine similarity of word unigrams + bigrams.
A pair links when that measure is 0.8+, **or** the same measure with capitalised words (English names,
places) masked is 0.8+ — the same model with different names — **or** the cosine of character 4-grams
over the masked tokens is 0.9+ (OCR misspellings and words run together). Pairs in **different papers**
are linked into groups (union-find). This finds "the same question with new numbers", and now also
"the same question with new names" and OCR-damaged repeats. Groups are labelled in the app as a
wording-based hint, never counted in the reviewed numbers, and never change a question. Hindi names
have no case distinction and are not masked.

## Paper dates

`documents.exam_year / exam_date / exam_shift / paper_date_status (unknown | suggested | confirmed)`.

- Suggested after segmentation from the file name and the start of the first page
  (`app/domain/paper_date.py`): dates like `2 July 2019`, `02/07/2019` (day first), `2019-07-02`,
  `July 2, 2019`; shifts only next to the word "shift". Several different dates, or a file name and page
  that disagree, give no suggestion for that part (the reason says so). A confirmed date is never
  overwritten by a re-parse.
- Confirmed in the paper's review screen (`PUT /documents/{id}/paper-date`; all null = "date unknown").

## Repeat Radar (all learners)

The same question, pooled across learners who opted in, so a new learner sees what repeats before
importing anything. `app/domain/radar.py` (pure) + `app/services/radar_service.py`;
`GET /api/v1/radar?exam=`, `GET/PUT /api/v1/radar/settings` (`users.radar_opt_in`, migration 0011).

| Rule | Why |
|---|---|
| **Opt-in**, off by default (Profile, or the *All learners* view); the switch says exactly what is shared | New use of the learner's data; privacy policy updated |
| Only papers with a **confirmed date and shift** contribute; a shift = exam + date + shift | Identifies the same paper across accounts without sharing files |
| Counts are **read live** from confirmed topics/patterns of non-rejected source questions | Nothing copied: opting out or deleting the account removes them at once |
| Each account counts once per shift (largest contribution) | Re-importing can't double-count |
| A shift is published only with **at least 2 accounts**; a count only when at least 2 accounts report the **same** number (a missing topic counts as 0; ties withheld) | One account alone can never publish or skew a number |
| Output has no account, paper or question ids, filenames or text; withheld counts are reported as a number | Privacy; transparency about gaps |

The app shows the basis ("Based on 6 exam shifts reviewed by learners (2019–2024)"), how shifts are
counted, how many counts were withheld, and "In most shifts" (same 50 % / 3 rule as for own papers).

Not done yet: the **response-sheet score checker** (import a candidate's official response sheet, exact
score with the verified marking scheme, questions added to practice) is waiting for a real response-sheet
sample to build and test the importer against; it will also feed the Radar.

## Limits

- Results depend on how many papers are imported and reviewed; with one paper nothing "repeats".
- Pattern suggestions cover only listed patterns (41 of 100 questions of the sample CHSL paper got one);
  AI pattern suggestions can fill more, but still only from the topic's existing list. The rest stay
  without a type until a reviewer names one.
- Similarity is wording- and character-level and per topic; it is not a semantic match, and it never
  counts in the reviewed numbers.
- The Radar needs at least two opted-in learners per shift with confirmed dates and shifts; until then it
  shows nothing. Agreement is on exact counts, so partial reviews withhold numbers rather than guess.

## Not repeated

The same screen has a **Repeated / Not repeated** switch. "Not repeated" shows, for the current exam and
the same papers (yours or the shared bank):

- **Syllabus topics not seen**: topics of the exam (shared and your own) that no question in these papers
  has, confirmed or suggested. "Study" opens the topic in the Study tab.
- **Topics that came in only one paper** (reviewed questions only).
- **Question types not seen yet** for the topics that did come.

It always says what it is based on and that it is **not a prediction**: a topic missing from a few papers
can still be asked. Questions without a topic are counted, because some of them may belong to a topic
listed as not seen.

