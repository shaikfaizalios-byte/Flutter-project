import 'package:flutter/foundation.dart';

import '../../../core/exams/exam_catalog.dart';

/// Questions of something per confirmed paper year.
@immutable
class YearCount {
  const YearCount(this.year, this.questions);

  factory YearCount.fromJson(Map<String, dynamic> json) =>
      YearCount(json['year'] as int, json['questions'] as int);

  final int year;
  final int questions;
}

/// How often something appeared in the learner's own papers (reviewed questions only).
@immutable
class RepeatCounts {
  const RepeatCounts({
    required this.questions,
    required this.papers,
    this.years = const [],
    this.marks,
    this.lastSeenYear,
    this.inRecentPapers,
  });

  factory RepeatCounts.fromJson(Map<String, dynamic> json) => RepeatCounts(
    questions: json['questions'] as int,
    papers: json['papers'] as int,
    marks: (json['marks'] as num?)?.toDouble(),
    years: [
      for (final y in json['years'] as List<dynamic>) YearCount.fromJson(y as Map<String, dynamic>),
    ],
    lastSeenYear: json['last_seen_year'] as int?,
    inRecentPapers: json['in_recent_papers'] as int?,
  );

  final int questions;
  final int papers;

  /// Marks of the questions that state them; null when none does.
  final double? marks;

  /// Only papers with a confirmed date.
  final List<YearCount> years;

  /// The most recent confirmed year it appeared in (null when none is dated).
  final int? lastSeenYear;

  /// How many of the 3 most recent confirmed-dated papers it appeared in (null when the
  /// report has fewer than 3 dated papers). A fact, never a prediction.
  final int? inRecentPapers;
}

@immutable
class PatternRepeat {
  const PatternRepeat({
    required this.patternId,
    required this.name,
    required this.confirmed,
    required this.unreviewed,
  });

  factory PatternRepeat.fromJson(Map<String, dynamic> json) => PatternRepeat(
    patternId: json['pattern_id'] as String,
    name: json['name'] as String,
    confirmed: RepeatCounts.fromJson(json['confirmed'] as Map<String, dynamic>),
    unreviewed: json['unreviewed'] as int,
  );

  final String patternId;
  final String name;
  final RepeatCounts confirmed;
  final int unreviewed;
}

@immutable
class TopicRepeat {
  const TopicRepeat({
    required this.topicId,
    required this.subject,
    required this.name,
    required this.confirmed,
    required this.unreviewed,
    this.patterns = const [],
    this.withoutPattern = 0,
  });

  factory TopicRepeat.fromJson(Map<String, dynamic> json) => TopicRepeat(
    topicId: json['topic_id'] as String,
    subject: json['subject'] as String,
    name: json['name'] as String,
    confirmed: RepeatCounts.fromJson(json['confirmed'] as Map<String, dynamic>),
    unreviewed: json['unreviewed'] as int,
    patterns: [
      for (final p in json['patterns'] as List<dynamic>)
        PatternRepeat.fromJson(p as Map<String, dynamic>),
    ],
    withoutPattern: json['without_pattern'] as int,
  );

  final String topicId;
  final String subject;
  final String name;
  final RepeatCounts confirmed;
  final int unreviewed;
  final List<PatternRepeat> patterns;
  final int withoutPattern;
}

@immutable
class SimilarQuestion {
  const SimilarQuestion({
    this.reviewedWithFirst = false,
    this.documentId,
    required this.questionId,
    required this.documentFilename,
    required this.stemExcerpt,
    required this.verified,
    this.examYear,
    this.questionNumber,
  });

  factory SimilarQuestion.fromJson(Map<String, dynamic> json) => SimilarQuestion(
    reviewedWithFirst: json['reviewed_with_first'] as bool? ?? false,
    documentId: json['document_id'] as String?,
    questionId: json['question_id'] as String,
    documentFilename: json['document_filename'] as String,
    examYear: json['exam_year'] as int?,
    questionNumber: json['question_number'] as int?,
    stemExcerpt: json['stem_excerpt'] as String,
    verified: json['verified'] as bool,
  );

  final String questionId;
  final bool reviewedWithFirst;
  final String? documentId;
  final String documentFilename;
  final int? examYear;
  final int? questionNumber;
  final String stemExcerpt;
  final bool verified;
}

/// Questions worded alike (numbers ignored) in different papers: a wording-based suggestion.
@immutable
class SimilarGroup {
  const SimilarGroup({
    this.evidence = 'wording',
    required this.papers,
    required this.questions,
    this.subject,
    this.topicName,
    this.years = const [],
  });

  factory SimilarGroup.fromJson(Map<String, dynamic> json) => SimilarGroup(
    evidence: json['evidence'] as String? ?? 'wording',
    subject: json['subject'] as String?,
    topicName: json['topic_name'] as String?,
    papers: json['papers'] as int,
    years: [for (final y in json['years'] as List<dynamic>) y as int],
    questions: [
      for (final q in json['questions'] as List<dynamic>)
        SimilarQuestion.fromJson(q as Map<String, dynamic>),
    ],
  );

  final String evidence;

  final String? subject;
  final String? topicName;
  final int papers;
  final List<int> years;
  final List<SimilarQuestion> questions;
}

/// Which papers the numbers are based on.
@immutable
class PapersBasis {
  const PapersBasis({
    required this.total,
    required this.dated,
    required this.undated,
    this.years = const [],
  });

  factory PapersBasis.fromJson(Map<String, dynamic> json) => PapersBasis(
    total: json['total'] as int,
    dated: json['dated'] as int,
    undated: json['undated'] as int,
    years: [for (final y in json['years'] as List<dynamic>) y as int],
  );

  final int total;
  final int dated;
  final int undated;
  final List<int> years;
}

/// Starter papers: what the shared bank holds for one exam (verified questions only).
@immutable
class SharedBankExam {
  const SharedBankExam({required this.examCode, required this.papers, required this.questions});

  factory SharedBankExam.fromJson(Map<String, dynamic> json) => SharedBankExam(
    examCode: json['exam_code'] as String,
    papers: json['papers'] as int,
    questions: json['questions'] as int,
  );

  final String examCode;
  final int papers;
  final int questions;
}

/// A topic of the exam (name only).
@immutable
class TopicRef {
  const TopicRef({
    required this.topicId,
    required this.subject,
    required this.name,
    this.dropped = false,
  });

  factory TopicRef.fromJson(Map<String, dynamic> json) => TopicRef(
    topicId: json['topic_id'] as String,
    subject: json['subject'] as String,
    name: json['name'] as String,
    dropped: json['dropped'] as bool? ?? false,
  );

  final String topicId;
  final String subject;
  final String name;

  /// In the syllabus of the counted papers, but not in the current one.
  final bool dropped;
}

/// A question type of a topic that appeared, never seen in these papers.
@immutable
class PatternGap {
  const PatternGap({required this.topicName, required this.name});

  factory PatternGap.fromJson(Map<String, dynamic> json) =>
      PatternGap(topicName: json['topic_name'] as String, name: json['name'] as String);

  final String topicName;
  final String name;
}

/// What these papers did not ask (for one exam). Not a prediction.
@immutable
class NotRepeated {
  const NotRepeated({
    this.notSeen = const [],
    this.patternsNotSeen = const [],
    this.questionsWithoutTopic = 0,
  });

  factory NotRepeated.fromJson(Map<String, dynamic>? json) => json == null
      ? const NotRepeated()
      : NotRepeated(
          notSeen: [
            for (final t in json['not_seen'] as List<dynamic>)
              TopicRef.fromJson(t as Map<String, dynamic>),
          ],
          patternsNotSeen: [
            for (final g in json['patterns_not_seen'] as List<dynamic>)
              PatternGap.fromJson(g as Map<String, dynamic>),
          ],
          questionsWithoutTopic: json['questions_without_topic'] as int,
        );

  /// Syllabus topics with no question in these papers.
  final List<TopicRef> notSeen;
  final List<PatternGap> patternsNotSeen;

  /// Questions without a topic yet: some may belong to [notSeen] topics.
  final int questionsWithoutTopic;
}

@immutable
class RepeatsReport {
  const RepeatsReport({
    required this.papers,
    this.topics = const [],
    this.similarGroups = const [],
    this.examCode,
    this.notRepeated = const NotRepeated(),
    this.countingUnit = 'paper',
    this.nameSuggestions = const [],
  });

  factory RepeatsReport.fromJson(Map<String, dynamic> json) => RepeatsReport(
    examCode: json['exam_code'] as String?,
    papers: PapersBasis.fromJson(json['papers'] as Map<String, dynamic>),
    topics: [
      for (final t in json['topics'] as List<dynamic>)
        TopicRepeat.fromJson(t as Map<String, dynamic>),
    ],
    similarGroups: [
      for (final g in json['similar_groups'] as List<dynamic>)
        SimilarGroup.fromJson(g as Map<String, dynamic>),
    ],
    notRepeated: NotRepeated.fromJson(json['not_repeated'] as Map<String, dynamic>?),
    countingUnit: json['counting_unit'] as String? ?? 'paper',
    nameSuggestions: [
      for (final s in json['name_suggestions'] as List<dynamic>? ?? const [])
        NameSuggestion.fromJson(s as Map<String, dynamic>),
    ],
  );

  final String? examCode;
  final PapersBasis papers;
  final List<TopicRepeat> topics;
  final List<SimilarGroup> similarGroups;
  final NotRepeated notRepeated;

  /// "paper", or "session" when papers of one sitting count once.
  final String countingUnit;

  /// Alike questions with no model yet, worth naming.
  final List<NameSuggestion> nameSuggestions;

  /// Topics that came in exactly one of these papers (reviewed questions only).
  List<TopicRepeat> get seenOnce => [
    for (final t in topics)
      if (t.confirmed.papers == 1) t,
  ];
}

/// Questions worded alike across papers with no model yet. Nothing exists until someone names it.
@immutable
class NameSuggestion {
  const NameSuggestion({
    required this.topicId,
    required this.topicName,
    required this.papers,
    required this.questions,
  });

  factory NameSuggestion.fromJson(Map<String, dynamic> json) => NameSuggestion(
    topicId: json['topic_id'] as String,
    topicName: json['topic_name'] as String,
    papers: json['papers'] as int,
    questions: [
      for (final q in json['questions'] as List<dynamic>)
        SimilarQuestion.fromJson(q as Map<String, dynamic>),
    ],
  );

  final String topicId;
  final String topicName;
  final int papers;
  final List<SimilarQuestion> questions;
}

/// Whether ranking by marks would say anything: the topics don't all carry the same marks.
bool marksVary(List<TopicRepeat> topics) {
  final marks = {for (final t in topics) t.confirmed.marks};
  return marks.length > 1;
}

/// Most marks first; topics with no marks last. Ties keep the order they came in.
List<TopicRepeat> byMarks(List<TopicRepeat> topics) {
  final indexed = topics.indexed.toList();
  indexed.sort((a, b) {
    final difference = (b.$2.confirmed.marks ?? -1).compareTo(a.$2.confirmed.marks ?? -1);
    return difference != 0 ? difference : a.$1.compareTo(b.$1);
  });
  return [for (final (_, topic) in indexed) topic];
}

/// Named, shown-in-the-app rule for calling something "seen in most papers": at least
/// [minPapers] papers imported and present in at least [share] of them. Below [reliablePapers]
/// counts are a small sample (a topic seen 2-3 times can be chance). The numbers come from the
/// exam's profile; they are product choices, not research or a statistical test.
class RepeatRules {
  const RepeatRules({required this.share, required this.minPapers, required this.reliablePapers});

  factory RepeatRules.of(ExamProfile profile) => RepeatRules(
    share: profile.repeatShare,
    minPapers: profile.minPapers,
    reliablePapers: profile.reliablePapers,
  );

  final double share;
  final int minPapers;
  final int reliablePapers;

  bool isSmallSample(PapersBasis basis) => basis.total > 0 && basis.total < reliablePapers;

  bool seenInMostPapers(RepeatCounts counts, PapersBasis basis) =>
      basis.total >= minPapers && counts.papers / basis.total >= share;
}
