import 'package:flutter/foundation.dart';

import '../../../core/utils/calendar_date.dart';
import '../../concepts/domain/concept.dart';

enum VerificationStatus {
  unverified,
  verified,
  rejected;

  static VerificationStatus fromCode(String code) =>
      values.firstWhere((s) => s.name == code, orElse: () => unverified);
}

/// Where a question came from. AI-generated questions (Phase 9) must always be labelled.
enum QuestionOrigin {
  source,
  ai,
  library;

  static QuestionOrigin fromCode(String code) => switch (code) {
    'ai' => ai,
    'library' => library,
    _ => source,
  };
}

@immutable
class QuestionOption {
  const QuestionOption({required this.position, required this.label, required this.text});

  factory QuestionOption.fromJson(Map<String, dynamic> json) => QuestionOption(
    position: json['position'] as int,
    label: json['label'] as String,
    text: json['text'] as String,
  );

  final int position;
  final String label;
  final String text;
}

@immutable
class QuestionIssue {
  const QuestionIssue({required this.code, required this.detail, required this.resolved});

  factory QuestionIssue.fromJson(Map<String, dynamic> json) => QuestionIssue(
    code: json['code'] as String,
    detail: json['detail'] as String? ?? '',
    resolved: json['resolved'] as bool? ?? false,
  );

  final String code;
  final String detail;
  final bool resolved;
}

@immutable
class TopicRef {
  const TopicRef({required this.id, required this.subject, required this.name});

  factory TopicRef.fromJson(Map<String, dynamic> json) => TopicRef(
    id: json['id'] as String,
    subject: json['subject'] as String,
    name: json['name'] as String,
  );

  final String id;
  final String subject;
  final String name;
}

/// A named question type within a topic (e.g. Venn diagrams: "Relationship between classes").
@immutable
class PatternRef {
  const PatternRef({required this.id, required this.topicId, required this.name});

  factory PatternRef.fromJson(Map<String, dynamic> json) => PatternRef(
    id: json['id'] as String,
    topicId: json['topic_id'] as String,
    name: json['name'] as String,
  );

  final String id;
  final String topicId;
  final String name;
}

@immutable
class Passage {
  const Passage({required this.text, this.firstQuestion, this.lastQuestion});

  factory Passage.fromJson(Map<String, dynamic> json) => Passage(
    text: json['text'] as String,
    firstQuestion: json['first_question'] as int?,
    lastQuestion: json['last_question'] as int?,
  );

  final String text;
  final int? firstQuestion;
  final int? lastQuestion;
}

/// What a figure cropped from the source PDF shows.
enum FigureKind {
  /// A figure inside the question (Venn diagram, figure series, chart, formula).
  stem,

  /// An option that is a figure; see [QuestionFigure.optionPosition].
  option,

  /// The whole question as printed, because its text could not be read in full.
  original;

  static FigureKind fromCode(String code) =>
      values.firstWhere((k) => k.name == code, orElse: () => stem);
}

/// An image cropped from the question's source page. Its pixels are fetched separately.
@immutable
class QuestionFigure {
  const QuestionFigure({
    required this.id,
    required this.kind,
    required this.pageNumber,
    required this.width,
    required this.height,
    this.optionPosition,
    this.byReviewer = false,
    this.url,
  });

  factory QuestionFigure.fromJson(Map<String, dynamic> json) => QuestionFigure(
    id: json['id'] as String,
    kind: FigureKind.fromCode(json['kind'] as String),
    optionPosition: json['option_position'] as int?,
    pageNumber: json['page_number'] as int,
    width: json['width'] as int,
    height: json['height'] as int,
    byReviewer: json['source'] == 'reviewer',
    url: json['url'] as String?,
  );

  /// A cacheable link for a figure every learner may see (a CDN may serve it); null for the
  /// learner's own papers, which come from the signed-in endpoint.
  final String? url;

  final String id;
  final FigureKind kind;
  final int? optionPosition;
  final int pageNumber;

  /// Image size in pixels (rendered at 2× the PDF's point size).
  final int width;
  final int height;

  /// Marked on the page by a reviewer (rather than found in the PDF by PrepLoop).
  final bool byReviewer;
}

List<QuestionFigure> figuresFromJson(Object? json) => [
  for (final f in json as List<dynamic>? ?? const [])
    QuestionFigure.fromJson(f as Map<String, dynamic>),
];

/// Figures shown with the question text (not with an option), the printed original first.
List<QuestionFigure> questionFigures(List<QuestionFigure> figures) => [
  for (final f in figures)
    if (f.kind == FigureKind.original) f,
  for (final f in figures)
    if (f.kind == FigureKind.stem) f,
];

/// The figure of the option at [position], if that option is a figure.
QuestionFigure? optionFigure(List<QuestionFigure> figures, int position) =>
    figures.where((f) => f.kind == FigureKind.option && f.optionPosition == position).firstOrNull;

/// A question-bank entry with its provenance. Server is the source of truth.
@immutable
/// How an AI-generated question was made (never an official question).
@immutable
class AiProvenance {
  const AiProvenance({
    required this.provider,
    required this.model,
    required this.promptVersion,
    this.sourceQuestionId,
    this.sourceNote,
  });

  factory AiProvenance.fromJson(Map<String, dynamic> json) => AiProvenance(
    provider: json['provider'] as String,
    model: json['model'] as String,
    promptVersion: json['prompt_version'] as String,
    sourceQuestionId: json['source_question_id'] as String?,
    sourceNote: json['source_note'] as String?,
  );

  final String provider;
  final String model;
  final String promptVersion;
  final String? sourceQuestionId;
  final String? sourceNote;
}

enum AiDraftStatus { draft, approved, rejected }

/// An AI explanation for a source question without one. Always labelled "AI-generated".
@immutable
class AiExplanation {
  const AiExplanation({
    required this.id,
    required this.questionId,
    required this.text,
    required this.status,
    required this.modelConfident,
    required this.model,
    this.edited = false,
  });

  factory AiExplanation.fromJson(Map<String, dynamic> json) => AiExplanation(
    id: json['id'] as String,
    questionId: json['question_id'] as String,
    text: json['text'] as String,
    status: AiDraftStatus.values.byName(json['status'] as String),
    modelConfident: json['model_confident'] as bool,
    model: json['model'] as String,
    edited: json['edited'] as bool? ?? false,
  );

  final String id;
  final String questionId;
  final String text;
  final AiDraftStatus status;

  /// False when the model doubted the given answer; reviewers see a warning.
  final bool modelConfident;
  final String model;
  final bool edited;
}

/// The answer the paper gave when PrepLoop first read the question (all null: it gave none).
@immutable
class PaperAnswer {
  const PaperAnswer({
    this.source,
    this.optionPosition,
    this.optionLabel,
    this.optionText,
    this.typedAnswer,
    this.writtenAnswer,
  });

  factory PaperAnswer.fromJson(Map<String, dynamic> json) => PaperAnswer(
    source: json['source'] as String?,
    optionPosition: json['option_position'] as int?,
    optionLabel: json['option_label'] as String?,
    optionText: json['option_text'] as String?,
    typedAnswer: json['typed_answer'] as String?,
    writtenAnswer: json['written_answer'] as String?,
  );

  /// `answer_key` or `inline` (printed with the question); null: the paper gave no answer.
  final String? source;
  final int? optionPosition;
  final String? optionLabel;
  final String? optionText;
  final String? typedAnswer;
  final String? writtenAnswer;
}

/// A question's wording and answer at one point of its history.
@immutable
class QuestionSnapshot {
  const QuestionSnapshot({
    required this.stem,
    required this.options,
    required this.answerType,
    this.correctPosition,
    this.typedAnswer,
    this.modelAnswer,
  });

  factory QuestionSnapshot.fromJson(Map<String, dynamic> json) => QuestionSnapshot(
    stem: json['stem'] as String,
    options: [
      for (final o in json['options'] as List<dynamic>)
        ((o as Map<String, dynamic>)['label'] as String, o['text'] as String),
    ],
    answerType: json['answer_type'] as String? ?? 'choice',
    correctPosition: json['correct_option_position'] as int?,
    typedAnswer: json['typed_answer'] as String?,
    modelAnswer: json['model_answer'] as String?,
  );

  final String stem;

  /// (printed label, text) in display order.
  final List<(String, String)> options;
  final String answerType;
  final int? correctPosition;
  final String? typedAnswer;
  final String? modelAnswer;
}

/// One entry of a question's history (oldest first): its state after the action.
@immutable
class QuestionRevision {
  const QuestionRevision({
    required this.id,
    required this.action,
    required this.actor,
    required this.changed,
    required this.snapshot,
    required this.createdAt,
  });

  factory QuestionRevision.fromJson(Map<String, dynamic> json) => QuestionRevision(
    id: json['id'] as String,
    action: json['action'] as String,
    actor: json['actor'] as String,
    changed: [for (final c in json['changed'] as List<dynamic>) c as String],
    snapshot: QuestionSnapshot.fromJson(json['snapshot'] as Map<String, dynamic>),
    createdAt: DateTime.parse(json['created_at'] as String),
  );

  final String id;

  /// extracted (read from the paper), generated (written by AI), baseline (the state when
  /// history began; earlier edits unknown) or edited (changed in review).
  final String action;

  /// rules (PrepLoop's reading rules), ai, reviewer or migration.
  final String actor;

  /// Fields that changed: stem, options, answer_type, correct_option_position,
  /// typed_answer, model_answer, answer_source, explanation.
  final List<String> changed;
  final QuestionSnapshot snapshot;
  final DateTime createdAt;
}

class BankQuestion {
  const BankQuestion({
    required this.id,
    required this.origin,
    required this.examCode,
    required this.stem,
    required this.language,
    required this.options,
    required this.issues,
    required this.status,
    required this.sourcePages,
    required this.imageDependent,
    required this.topicStatus,
    this.section,
    this.subject,
    this.topic,
    this.documentId,
    this.documentFilename,
    this.sourceNumber,
    this.passage,
    this.correctPosition,
    this.answerType = 'choice',
    this.format = 'single_correct',
    this.answerSpec,
    this.keyStage,
    this.keyOutcome = 'one',
    this.acceptedPositions = const [],
    this.keyChanged = false,
    this.marks,
    this.wordLimit,
    this.choiceGroup,
    this.typedAnswer,
    this.typedAnswerNumeric = false,
    this.modelAnswer,
    this.answerSource,
    this.readByAi = false,
    this.librarySource,
    this.explanation,
    this.topicSuggestedBy,
    this.topicSuggestionReason,
    this.pattern,
    this.patternStatus = 'unassigned',
    this.patternSuggestionReason,
    this.figures = const [],
    this.ai,
    this.aiExplanation,
    this.readOnly = false,
    this.sharedSource,
    this.answerOrigin = 'none',
    this.paperAnswer,
  });

  factory BankQuestion.fromJson(Map<String, dynamic> json) => BankQuestion(
    id: json['id'] as String,
    origin: QuestionOrigin.fromCode(json['origin'] as String),
    examCode: json['exam_code'] as String?,
    section: json['section'] as String?,
    subject: json['subject'] as String?,
    topic: json['topic'] == null ? null : TopicRef.fromJson(json['topic'] as Map<String, dynamic>),
    topicStatus: json['topic_status'] as String,
    topicSuggestedBy: json['topic_suggested_by'] as String?,
    topicSuggestionReason: json['topic_suggestion_reason'] as String?,
    pattern: json['pattern'] == null
        ? null
        : PatternRef.fromJson(json['pattern'] as Map<String, dynamic>),
    patternStatus: json['pattern_status'] as String? ?? 'unassigned',
    patternSuggestionReason: json['pattern_suggestion_reason'] as String?,
    figures: figuresFromJson(json['figures']),
    ai: json['ai'] == null ? null : AiProvenance.fromJson(json['ai'] as Map<String, dynamic>),
    aiExplanation: json['ai_explanation'] == null
        ? null
        : AiExplanation.fromJson(json['ai_explanation'] as Map<String, dynamic>),
    stem: json['stem'] as String,
    language: ContentLanguage.fromCode(json['language'] as String),
    documentId: json['document_id'] as String?,
    documentFilename: json['document_filename'] as String?,
    readOnly: json['read_only'] as bool? ?? false,
    sharedSource: json['shared_source'] as String?,
    sourceNumber: json['source_question_number'] as int?,
    sourcePages: [for (final p in json['source_pages'] as List<dynamic>) p as int],
    passage: json['passage'] == null
        ? null
        : Passage.fromJson(json['passage'] as Map<String, dynamic>),
    options: [
      for (final o in json['options'] as List<dynamic>)
        QuestionOption.fromJson(o as Map<String, dynamic>),
    ],
    correctPosition: json['correct_option_position'] as int?,
    answerType: json['answer_type'] as String? ?? 'choice',
    format: json['format'] as String? ?? 'single_correct',
    keyStage: json['key_stage'] as String?,
    keyOutcome: json['key_outcome'] as String? ?? 'one',
    acceptedPositions: (json['accepted_positions'] as List<dynamic>? ?? const []).cast<int>(),
    keyChanged: json['key_changed'] as bool? ?? false,
    answerSpec: json['answer_spec'] as Map<String, dynamic>?,
    marks: (json['marks'] as num?)?.toDouble(),
    wordLimit: json['word_limit'] as int?,
    choiceGroup: json['choice_group'] as String?,
    typedAnswer: json['typed_answer'] as String?,
    typedAnswerNumeric: json['typed_answer_numeric'] as bool? ?? false,
    modelAnswer: json['model_answer'] as String?,
    answerSource: json['answer_source'] as String?,
    answerOrigin: json['answer_origin'] as String? ?? 'none',
    paperAnswer: json['paper_answer'] == null
        ? null
        : PaperAnswer.fromJson(json['paper_answer'] as Map<String, dynamic>),
    readByAi: json['extracted_by'] == 'ai',
    librarySource: json['library_source'] as String?,
    explanation: json['explanation'] as String?,
    imageDependent: json['image_dependent'] as bool,
    status: VerificationStatus.fromCode(json['verification_status'] as String),
    issues: [
      for (final i in json['issues'] as List<dynamic>)
        QuestionIssue.fromJson(i as Map<String, dynamic>),
    ],
  );

  final String id;
  final QuestionOrigin origin;
  final String? examCode;
  final String? section;
  final String? subject;
  final TopicRef? topic;
  final String topicStatus; // unassigned | suggested | confirmed

  /// Who suggested the topic while [topicStatus] is "suggested": `keywords` or `ai`.
  final String? topicSuggestedBy;

  /// Why the topic was suggested (matched keywords or the AI model), while suggested.
  final String? topicSuggestionReason;

  /// Question type within the topic, and whether it is only suggested.
  final PatternRef? pattern;
  final String patternStatus; // unassigned | suggested | confirmed
  final String? patternSuggestionReason;

  /// Figures cropped from the source PDF (diagram questions, figure options, formulas).
  final List<QuestionFigure> figures;

  /// Set for AI-generated questions.
  final AiProvenance? ai;

  /// Latest AI explanation (draft or approved) for a source question without one.
  final AiExplanation? aiExplanation;
  final String stem;
  final ContentLanguage language;
  final String? documentId;
  final String? documentFilename;

  /// From the shared bank (another account's paper): shown read-only.
  final bool readOnly;

  /// Where the shared paper came from.
  final String? sharedSource;
  final int? sourceNumber;
  final List<int> sourcePages;
  final Passage? passage;
  final List<QuestionOption> options;
  final int? correctPosition;

  /// "choice" (pick an option) or "typed" (type the answer in, e.g. CAT TITA).
  final String answerType;

  /// How it is answered (the server's question formats), and its answer if it keeps its own.
  final String format;
  final Map<String, dynamic>? answerSpec;

  /// `provisional` or `final`; null when no official key was entered.
  final String? keyStage;

  /// `one`, `several` or `dropped`.
  final String keyOutcome;
  final List<int> acceptedPositions;

  /// The final key differs from the provisional one.
  final bool keyChanged;

  /// As the paper prints them, mostly for descriptive questions.
  final double? marks;
  final int? wordLimit;
  final String? choiceGroup;
  final String? typedAnswer;
  final bool typedAnswerNumeric;
  bool get isTyped => answerType == 'typed';

  /// Q&A notes: no options; the answer as written in the notes ([modelAnswer]).
  bool get isWritten => answerType == 'written';
  final String? modelAnswer;
  final String? answerSource;

  /// Where the current answer comes from: `paper` (as read from it), `reviewer` (set or
  /// changed in review), `ai` (AI-generated question) or `none`.
  final String answerOrigin;

  /// What the paper said, when the answer is a reviewer's and the question's history goes
  /// back to its reading; null when that isn't known.
  final PaperAnswer? paperAnswer;

  /// Read out of the paper by AI (compare with the source page before verifying).
  final bool readByAi;

  /// `official_pyq`, `original_expert` or `original_ai_verified`, for a library question.
  final String? librarySource;
  final String? explanation;
  final bool imageDependent;
  final VerificationStatus status;
  final List<QuestionIssue> issues;

  List<QuestionIssue> get openIssues => [
    for (final i in issues)
      if (!i.resolved) i,
  ];

  /// Copy with fields that AI actions and reports change. Nullable fields take a getter so
  /// they can be cleared: `copyWith(topic: () => null)`.
  BankQuestion copyWith({
    TopicRef? Function()? topic,
    String? topicStatus,
    String? Function()? topicSuggestedBy,
    String? Function()? topicSuggestionReason,
    AiExplanation? Function()? aiExplanation,
    VerificationStatus? status,
    List<QuestionIssue>? issues,
  }) => BankQuestion(
    id: id,
    origin: origin,
    examCode: examCode,
    stem: stem,
    language: language,
    options: options,
    issues: issues ?? this.issues,
    status: status ?? this.status,
    sourcePages: sourcePages,
    imageDependent: imageDependent,
    topicStatus: topicStatus ?? this.topicStatus,
    section: section,
    subject: subject,
    topic: topic != null ? topic() : this.topic,
    documentId: documentId,
    documentFilename: documentFilename,
    readOnly: readOnly,
    sharedSource: sharedSource,
    sourceNumber: sourceNumber,
    passage: passage,
    correctPosition: correctPosition,
    answerType: answerType,
    format: format,
    answerSpec: answerSpec,
    keyStage: keyStage,
    keyOutcome: keyOutcome,
    acceptedPositions: acceptedPositions,
    keyChanged: keyChanged,
    marks: marks,
    wordLimit: wordLimit,
    choiceGroup: choiceGroup,
    typedAnswer: typedAnswer,
    typedAnswerNumeric: typedAnswerNumeric,
    modelAnswer: modelAnswer,
    answerSource: answerSource,
    answerOrigin: answerOrigin,
    paperAnswer: paperAnswer,
    readByAi: readByAi,
    explanation: explanation,
    topicSuggestedBy: topicSuggestedBy != null ? topicSuggestedBy() : this.topicSuggestedBy,
    topicSuggestionReason: topicSuggestionReason != null
        ? topicSuggestionReason()
        : this.topicSuggestionReason,
    pattern: pattern,
    patternStatus: patternStatus,
    patternSuggestionReason: patternSuggestionReason,
    figures: figures,
    ai: ai,
    aiExplanation: aiExplanation != null ? aiExplanation() : this.aiExplanation,
  );
}

/// When a paper was held: suggested from its file name / first page, confirmed by the reviewer.
@immutable
class PaperDate {
  const PaperDate({this.year, this.date, this.shift, this.status = 'unknown', this.reason});

  factory PaperDate.fromJson(Map<String, dynamic> json) => PaperDate(
    year: json['exam_year'] as int?,
    date: json['exam_date'] == null ? null : CalendarDate.tryParse(json['exam_date'] as String),
    shift: json['exam_shift'] as int?,
    status: json['status'] as String? ?? 'unknown',
    reason: json['reason'] as String?,
  );

  final int? year;
  final CalendarDate? date;
  final int? shift;
  final String status; // unknown | suggested | confirmed
  final String? reason;

  bool get confirmed => status == 'confirmed';
  bool get known => year != null || shift != null;
}

@immutable
class ParseSummary {
  const ParseSummary({
    required this.segmentationStatus,
    required this.questionsFound,
    required this.verified,
    required this.rejected,
    required this.withOpenIssues,
    required this.missingAnswers,
    required this.imageDependent,
    required this.sections,
    this.withFigures = 0,
    this.unreadableText = 0,
    this.topicsSuggested = 0,
    this.topicsUnassigned = 0,
    this.topicsAiPending = 0,
    this.patternsSuggested = 0,
    this.patternsAiPending = 0,
    this.paperDate = const PaperDate(),
    required this.documentIssues,
    this.formatName,
    this.pageCount = 0,
    this.aiReadStatus = AiReadStatus.none,
    this.aiReadPagesDone = 0,
    this.aiReadError,
    this.readByAi = 0,
    this.aiReadSuggested = false,
  });

  factory ParseSummary.fromJson(Map<String, dynamic> json) => ParseSummary(
    segmentationStatus: json['segmentation_status'] as String,
    questionsFound: json['questions_found'] as int,
    verified: json['verified'] as int,
    rejected: json['rejected'] as int,
    withOpenIssues: json['with_open_issues'] as int,
    missingAnswers: json['missing_answers'] as int,
    imageDependent: json['image_dependent'] as int,
    withFigures: json['with_figures'] as int? ?? 0,
    unreadableText: json['unreadable_text'] as int? ?? 0,
    topicsSuggested: json['topics_suggested'] as int? ?? 0,
    topicsUnassigned: json['topics_unassigned'] as int? ?? 0,
    topicsAiPending: json['topics_ai_pending'] as int? ?? 0,
    patternsSuggested: json['patterns_suggested'] as int? ?? 0,
    patternsAiPending: json['patterns_ai_pending'] as int? ?? 0,
    paperDate: json['paper_date'] == null
        ? const PaperDate()
        : PaperDate.fromJson(json['paper_date'] as Map<String, dynamic>),
    sections: [for (final s in json['sections'] as List<dynamic>) s as String],
    formatName: (json['exam_format'] as Map<String, dynamic>?)?['name'] as String?,
    pageCount: json['page_count'] as int? ?? 0,
    aiReadStatus: AiReadStatus.fromCode(json['ai_read_status'] as String? ?? 'none'),
    aiReadPagesDone: json['ai_read_pages_done'] as int? ?? 0,
    aiReadError: json['ai_read_error'] as String?,
    readByAi: json['read_by_ai'] as int? ?? 0,
    documentIssues: [
      for (final i in json['document_issues'] as List<dynamic>)
        QuestionIssue.fromJson(i as Map<String, dynamic>),
    ],
  );

  final String segmentationStatus; // pending | completed | failed
  final int questionsFound;
  final int verified;
  final int rejected;
  final int withOpenIssues;
  final int missingAnswers;
  final int imageDependent;
  final int withFigures;
  final int unreadableText;

  /// Questions with a suggested (not yet accepted) topic.
  final int topicsSuggested;
  final int topicsUnassigned;

  /// Unassigned questions the AI has not been asked about yet.
  final int topicsAiPending;

  /// Questions with a suggested (not yet accepted) pattern.
  final int patternsSuggested;

  /// Questions with a topic but no pattern, not yet sent to the AI for one.
  final int patternsAiPending;
  final PaperDate paperDate;
  final List<String> sections;
  final String? formatName;
  final List<QuestionIssue> documentIssues;

  final int pageCount;

  /// Reading the paper with AI (asked by the learner when the rules found too little).
  final AiReadStatus aiReadStatus;
  final int aiReadPagesDone;
  final String? aiReadError;

  /// Questions read out of the paper by AI.
  final int readByAi;

  /// The rules' result suggests the layout could not be read reliably: offer "Read with AI".
  final bool aiReadSuggested;
}

enum AiReadStatus {
  none,
  queued,
  running,
  completed,
  failed;

  bool get inProgress => this == queued || this == running;

  static AiReadStatus fromCode(String code) =>
      values.firstWhere((s) => s.name == code, orElse: () => none);
}

/// Which questions to list.
@immutable
class QuestionQuery {
  const QuestionQuery({
    this.documentId,
    this.examCode,
    this.status,
    this.hasIssues,
    this.text = '',
    this.offset = 0,
  });

  /// Most questions one request returns; ask again from [offset] for the rest.
  static const pageSize = 100;

  final String? documentId;
  final String? examCode;
  final VerificationStatus? status;
  final bool? hasIssues;
  final String text;
  final int offset;

  QuestionQuery from(int offset) => QuestionQuery(
    documentId: documentId,
    examCode: examCode,
    status: status,
    hasIssues: hasIssues,
    text: text,
    offset: offset,
  );

  Map<String, Object> toParams() => {
    'limit': pageSize,
    if (offset > 0) 'offset': offset,
    'document_id': ?documentId,
    'exam': ?examCode,
    'status': ?status?.name,
    'has_issues': ?hasIssues,
    if (text.trim().isNotEmpty) 'q': text.trim(),
  };

  @override
  bool operator ==(Object other) =>
      other is QuestionQuery &&
      other.documentId == documentId &&
      other.examCode == examCode &&
      other.status == status &&
      other.hasIssues == hasIssues &&
      other.text == text &&
      other.offset == offset;

  @override
  int get hashCode => Object.hash(documentId, examCode, status, hasIssues, text, offset);
}

/// Reviewer edits sent to the server. Null fields are left unchanged, except those
/// listed in [clear].
@immutable
class QuestionEdit {
  const QuestionEdit({
    this.stem,
    this.options,
    this.correctPosition,
    this.answerType,
    this.typedAnswer,
    this.modelAnswer,
    this.format,
    this.answerSpec,
    this.marks,
    this.wordLimit,
    this.choiceGroup,
    this.explanation,
    this.topicId,
    this.patternId,
    this.imageDependent,
    this.status,
    this.clear = const {},
  });

  final String? stem;
  final List<(String label, String text)>? options;
  final int? correctPosition;
  final String? answerType;
  final String? typedAnswer;
  final String? modelAnswer;
  final String? format;
  final Map<String, dynamic>? answerSpec;
  final double? marks;
  final int? wordLimit;
  final String? choiceGroup;
  final String? explanation;
  final String? topicId;
  final String? patternId;
  final bool? imageDependent;
  final VerificationStatus? status;

  /// JSON field names to set to null (e.g. `topic_id`, `correct_option_position`).
  final Set<String> clear;

  Map<String, Object?> toJson() => {
    'stem': ?stem,
    if (options != null)
      'options': [
        for (final (label, text) in options!) {'label': label, 'text': text},
      ],
    'correct_option_position': ?correctPosition,
    'answer_type': ?answerType,
    'typed_answer': ?typedAnswer,
    'model_answer': ?modelAnswer,
    'format': ?format,
    'answer_spec': ?answerSpec,
    'marks': ?marks,
    'word_limit': ?wordLimit,
    'choice_group': ?choiceGroup,
    'explanation': ?explanation,
    'topic_id': ?topicId,
    'pattern_id': ?patternId,
    'image_dependent': ?imageDependent,
    'verification_status': ?status?.name,
    for (final field in clear) field: null,
  };
}

/// The official key of a question, as a reviewer enters it.
@immutable
class AnswerKeyEdit {
  const AnswerKeyEdit({
    required this.stage,
    required this.outcome,
    this.acceptedPositions,
    this.correctPosition,
  });

  final String? stage;
  final String outcome;
  final List<int>? acceptedPositions;
  final int? correctPosition;

  Map<String, dynamic> toJson() => {
    'stage': stage,
    'outcome': outcome,
    'accepted_positions': ?acceptedPositions,
    'correct_option_position': ?correctPosition,
  };
}
