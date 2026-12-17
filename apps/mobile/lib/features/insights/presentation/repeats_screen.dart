import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_features.dart';

import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_card.dart';
import '../../practice/application/practice_providers.dart';
import '../../question_bank/application/question_bank_providers.dart' show questionProvider;
import '../../practice/domain/practice_models.dart';
import '../../practice/presentation/practice_hub_screen.dart' show startAndOpen;
import '../data/insights_repository.dart';
import '../../../core/errors/app_failure.dart';
import '../../documents/presentation/documents_screen.dart' show uploadErrorMessage;
import '../../exams/application/exam_catalog_controller.dart';
import '../../exams/data/exams_repository.dart';
import '../../exams/presentation/topic_models_screen.dart';
import '../domain/radar.dart';
import '../domain/repeats.dart';
import 'radar_sharing_card.dart';
import '../../exams/application/active_exam.dart';
import '../../concepts/application/concepts_providers.dart';
import '../../../core/utils/display_text.dart';

/// Which topics and question types (patterns) repeat across the papers the learner imported.
/// Every number states its basis; reviewed counts are kept apart from suggestions.
/// The rules of the exam being shown.
final repeatRulesProvider = Provider<RepeatRules>(
  (ref) => RepeatRules.of(ref.watch(examProfileProvider(ref.watch(activeExamProvider)))),
);

class RepeatsScreen extends ConsumerStatefulWidget {
  const RepeatsScreen({super.key, this.initialView = 'mine'});

  /// 'mine' (your papers) or 'shared' (the shared bank's starter papers).
  final String initialView;

  @override
  ConsumerState<RepeatsScreen> createState() => _RepeatsScreenState();
}

class _RepeatsScreenState extends ConsumerState<RepeatsScreen> {
  String? _exam;
  late String _view = widget.initialView; // mine · shared: the shared bank · radar: all learners

  /// The other side: what these papers did not ask.
  bool _notRepeated = false;

  /// Rank topics by the marks they carried, where marks differ.
  bool _byMarks = false;

  Future<void> _nameModel(NameSuggestion group) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final name = await showDialog<String>(
      context: context,
      builder: (_) => ModelNameDialog(title: l10n.repeatsNameTitle),
    );
    if (name == null) return;
    try {
      await ref.read(examsRepositoryProvider).nameModel(group.topicId, name, [
        for (final q in group.questions) q.questionId,
      ]);
      ref.invalidate(repeatsProvider(_query));
    } on AppFailure catch (failure) {
      messenger.showSnackBar(SnackBar(content: Text(uploadErrorMessage(l10n, failure))));
    }
  }

  RepeatsQuery get _query => (examCode: _exam, scope: _view == 'shared' ? 'shared' : 'mine');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Repeats of the current exam (switched with the exam switcher).
    _exam = ref.watch(activeExamProvider);
    final radar = ref.watch(appFeaturesProvider).repeatRadar;
    final view = !radar && _view == 'radar' ? 'mine' : _view;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.repeatsTitle)),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: RefreshIndicator(
            onRefresh: () async => ref
              ..invalidate(repeatsProvider(_query))
              ..invalidate(radarProvider(_exam)),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: 'mine', label: Text(l10n.repeatsYourPapers)),
                      ButtonSegment(value: 'shared', label: Text(l10n.repeatsSharedBank)),
                      if (radar)
                        ButtonSegment(value: 'radar', label: Text(l10n.repeatsAllLearners)),
                    ],
                    selected: {view},
                    onSelectionChanged: (s) => setState(() => _view = s.first),
                  ),
                ),
                if (view != 'radar')
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: SegmentedButton<bool>(
                      showSelectedIcon: false,
                      segments: [
                        ButtonSegment(value: false, label: Text(l10n.repeatsKindRepeated)),
                        ButtonSegment(value: true, label: Text(l10n.repeatsKindNotRepeated)),
                      ],
                      selected: {_notRepeated},
                      onSelectionChanged: (s) => setState(() => _notRepeated = s.first),
                    ),
                  ),
                if (view == 'radar') ..._radar(context) else ..._own(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _radar(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return [
      ...switch (ref.watch(radarProvider(_exam))) {
        AsyncData(:final value) => _radarContent(context, value),
        AsyncError() => [
          EmptyState(
            icon: Icons.cloud_off,
            title: l10n.bankLoadError,
            action: OutlinedButton(
              onPressed: () => ref.invalidate(radarProvider(_exam)),
              child: Text(l10n.retry),
            ),
          ),
        ],
        _ => [
          const Padding(
            padding: EdgeInsets.all(AppSpacing.xl),
            child: Center(child: CircularProgressIndicator()),
          ),
        ],
      },
      const SizedBox(height: AppSpacing.md),
      RadarSharingCard(examCode: _exam),
    ];
  }

  List<Widget> _radarContent(BuildContext context, RadarReport report) {
    final l10n = AppLocalizations.of(context);
    final small = Theme.of(context).textTheme.bodySmall;
    final rules = ref.watch(repeatRulesProvider);
    final basis = report.basis;
    if (basis.shifts == 0) {
      return [
        SectionCard(
          icon: Icons.radar,
          title: l10n.radarEmptyTitle,
          child: Text(l10n.radarEmptyMessage(basis.minAccounts)),
        ),
      ];
    }
    final years = basis.years;
    return [
      SectionCard(
        icon: Icons.info_outline,
        title: years.isEmpty
            ? l10n.radarBasis(basis.shifts)
            : l10n.radarBasisYears(basis.shifts, years.first, years.last),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.xs,
          children: [
            Text(l10n.radarHowCounted(basis.minAccounts), style: small),
            if (basis.withheld > 0) Text(l10n.radarWithheld(basis.withheld), style: small),
            Text(l10n.radarMostRule((rules.share * 100).round(), rules.minPapers), style: small),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.md),
      for (final topic in report.topics)
        _RadarTopicCard(topic: topic, basis: basis, examCode: _exam),
    ];
  }

  List<Widget> _own(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return [
      ...switch (ref.watch(repeatsProvider(_query))) {
        AsyncData(:final value) => _content(context, value),
        AsyncError() => [
          EmptyState(
            icon: Icons.cloud_off,
            title: l10n.bankLoadError,
            action: OutlinedButton(
              onPressed: () => ref.invalidate(repeatsProvider(_query)),
              child: Text(l10n.retry),
            ),
          ),
        ],
        _ => [
          const Padding(
            padding: EdgeInsets.all(AppSpacing.xl),
            child: Center(child: CircularProgressIndicator()),
          ),
        ],
      },
    ];
  }

  List<Widget> _content(BuildContext context, RepeatsReport report) {
    final l10n = AppLocalizations.of(context);
    if (report.papers.total == 0 && _view == 'shared') {
      return [
        EmptyState(
          icon: Icons.public,
          title: l10n.repeatsSharedEmptyTitle,
          message: l10n.repeatsSharedEmptyMessage,
        ),
      ];
    }
    if (report.papers.total == 0) {
      final starter = ref.watch(sharedBankProvider).value?[_exam];
      return [
        EmptyState(
          icon: Icons.insights_outlined,
          title: l10n.repeatsEmptyTitle,
          message: l10n.repeatsEmptyMessage,
          action: Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            alignment: WrapAlignment.center,
            children: [
              // No papers of your own yet: the starter papers already show what repeats.
              if (starter != null && starter.papers > 0)
                FilledButton.icon(
                  icon: const Icon(Icons.public),
                  label: Text(l10n.starterSeeShared(starter.papers)),
                  onPressed: () => setState(() => _view = 'shared'),
                ),
              OutlinedButton.icon(
                icon: const Icon(Icons.upload_file),
                label: Text(l10n.repeatsImportPapers),
                onPressed: () => context.push(AppRoutes.documents),
              ),
            ],
          ),
        ),
      ];
    }
    if (_notRepeated) return _notRepeatedContent(context, report);
    final profiles = ref.watch(appFeaturesProvider).examProfiles;
    final reviewedInOrder = report.topics.where((t) => t.confirmed.questions > 0).toList();
    final canRankByMarks = profiles && marksVary(reviewedInOrder);
    final reviewed = canRankByMarks && _byMarks ? byMarks(reviewedInOrder) : reviewedInOrder;
    final unreviewedOnly = report.topics
        .where((t) => t.confirmed.questions == 0 && t.unreviewed > 0)
        .toList();
    return [
      _BasisCard(
        basis: report.papers,
        rules: ref.watch(repeatRulesProvider),
        shared: _view == 'shared',
      ),
      const SizedBox(height: AppSpacing.md),
      if (reviewed.isEmpty && unreviewedOnly.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: SectionCard(
            icon: Icons.rule,
            title: l10n.repeatsNeedsReviewTitle,
            child: Text(l10n.repeatsNeedsReviewMessage),
          ),
        ),
      if (report.countingUnit == 'session')
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: Text(l10n.repeatsSessionsNote),
        ),
      if (profiles)
        for (final group in report.nameSuggestions)
          SectionCard(
            icon: Icons.drive_file_rename_outline,
            title: l10n.repeatsNameTitle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.repeatsNameNote(group.papers, group.topicName)),
                for (final question in group.questions.take(3))
                  Text(
                    '· ${displayText(question.stemExcerpt)}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () => _nameModel(group),
                    child: Text(l10n.repeatsNameAction),
                  ),
                ),
              ],
            ),
          ),
      if (canRankByMarks)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: FilterChip(
            label: Text(l10n.repeatsByMarks),
            selected: _byMarks,
            onSelected: (on) => setState(() => _byMarks = on),
          ),
        ),
      for (final topic in [...reviewed, ...unreviewedOnly])
        _TopicCard(
          topic: topic,
          basis: report.papers,
          examCode: _exam,
          sessions: report.countingUnit == 'session',
        ),
      if (report.similarGroups.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.md),
        Text(l10n.repeatsSimilarTitle, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.xs),
        Text(l10n.repeatsSimilarNote, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: AppSpacing.sm),
        for (final group in report.similarGroups)
          _SimilarCard(group: group, basis: report.papers, query: _query),
      ],
    ];
  }
}

extension on _RepeatsScreenState {
  /// Syllabus topics these papers never asked, topics asked in only one paper, and question
  /// types not seen yet. Always with its basis and the warning that it is not a prediction.
  List<Widget> _notRepeatedContent(BuildContext context, RepeatsReport report) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final gaps = report.notRepeated;
    final small = theme.textTheme.bodySmall;
    final bySubject = <String, List<TopicRef>>{};
    for (final t in gaps.notSeen) {
      bySubject.putIfAbsent(t.subject, () => []).add(t);
    }
    final byTopic = <String, List<String>>{};
    for (final g in gaps.patternsNotSeen) {
      byTopic.putIfAbsent(g.topicName, () => []).add(g.name);
    }
    final once = report.seenOnce;

    void study(TopicRef topic) {
      ref.read(conceptQueryProvider.notifier)
        ..setSubject(topic.subject)
        ..setTopic(topic.name);
      context.go(AppRoutes.study);
    }

    return [
      _BasisCard(
        basis: report.papers,
        rules: ref.watch(repeatRulesProvider),
        shared: _view == 'shared',
      ),
      const SizedBox(height: AppSpacing.md),
      SectionCard(
        icon: Icons.info_outline,
        title: l10n.notRepeatedWhatTitle,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.xs,
          children: [
            Text(l10n.notRepeatedNotAPrediction, style: small),
            if (gaps.questionsWithoutTopic > 0)
              Text(l10n.notRepeatedWithoutTopic(gaps.questionsWithoutTopic), style: small),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.md),
      SectionCard(
        icon: Icons.visibility_off_outlined,
        title: l10n.notRepeatedNotSeenTitle(gaps.notSeen.length),
        child: gaps.notSeen.isEmpty
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    report.topics.isEmpty ? l10n.notRepeatedNoSyllabus : l10n.notRepeatedAllSeen,
                  ),
                  if (report.topics.isEmpty && _exam != null)
                    TextButton(
                      onPressed: () => context.push(AppRoutes.examTopics(_exam!)),
                      child: Text(l10n.masteryAddSyllabus),
                    ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final entry in bySubject.entries) ...[
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.sm),
                      child: Text(entry.key, style: theme.textTheme.titleSmall),
                    ),
                    for (final topic in entry.value)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        title: Text(topic.name),
                        subtitle: topic.dropped ? Text(l10n.notRepeatedDropped) : null,
                        trailing: TextButton(
                          onPressed: () => study(topic),
                          child: Text(l10n.notRepeatedStudy),
                        ),
                      ),
                  ],
                ],
              ),
      ),
      if (once.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.md),
        SectionCard(
          icon: Icons.looks_one_outlined,
          title: l10n.notRepeatedOnceTitle(once.length),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.notRepeatedOnceNote, style: small),
              for (final topic in once)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text('${topic.name}  ·  ${topic.subject}'),
                  subtitle: topic.confirmed.years.isEmpty
                      ? null
                      : Text(l10n.repeatsByYear(_years(topic.confirmed.years))),
                ),
            ],
          ),
        ),
      ],
      if (byTopic.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.md),
        SectionCard(
          icon: Icons.category_outlined,
          title: l10n.notRepeatedTypesTitle(gaps.patternsNotSeen.length),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.notRepeatedTypesNote, style: small),
              for (final entry in byTopic.entries)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: '${entry.key}: ', style: theme.textTheme.titleSmall),
                        TextSpan(text: entry.value.join(' · ')),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    ];
  }
}

class _BasisCard extends StatelessWidget {
  const _BasisCard({required this.basis, required this.rules, this.shared = false});

  final PapersBasis basis;
  final RepeatRules rules;

  /// Counting the shared bank rather than the learner's own papers.
  final bool shared;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final small = Theme.of(context).textTheme.bodySmall;
    final years = basis.years;
    return SectionCard(
      icon: Icons.info_outline,
      title: switch ((shared, years.isEmpty)) {
        (true, true) => l10n.repeatsBasisShared(basis.total),
        (true, false) => l10n.repeatsBasisSharedYears(basis.total, years.first, years.last),
        (false, true) => l10n.repeatsBasis(basis.total),
        (false, false) => l10n.repeatsBasisYears(basis.total, years.first, years.last),
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.xs,
        children: [
          if (rules.isSmallSample(basis))
            Text(
              l10n.repeatsSmallSample(basis.total, rules.reliablePapers),
              style: small?.copyWith(color: Theme.of(context).colorScheme.tertiary),
            ),
          if (basis.undated > 0) Text(l10n.repeatsUndated(basis.undated), style: small),
          Text(l10n.repeatsReviewedNote, style: small),
          Text(
            l10n.repeatsMostPapersRule((rules.share * 100).round(), rules.minPapers),
            style: small,
          ),
        ],
      ),
    );
  }
}

String _counts(
  AppLocalizations l10n,
  RepeatCounts counts,
  PapersBasis basis, {
  bool sessions = false,
}) => [
  sessions
      ? l10n.repeatsInSessions(counts.papers, basis.total, counts.questions)
      : l10n.repeatsInPapers(counts.papers, basis.total, counts.questions),
  if (counts.marks case final marks?)
    l10n.repeatsMarks(marks.toStringAsFixed(marks % 1 == 0 ? 0 : 1)),
].join(' · ');

String _years(List<YearCount> years) => years.map((y) => '${y.year}: ${y.questions}').join(' · ');

class _TopicCard extends ConsumerWidget {
  const _TopicCard({
    required this.topic,
    required this.basis,
    required this.examCode,
    this.sessions = false,
  });

  final TopicRepeat topic;
  final PapersBasis basis;
  final String? examCode;
  final bool sessions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final small = theme.textTheme.bodySmall;
    final most = ref.watch(repeatRulesProvider).seenInMostPapers(topic.confirmed, basis);
    final subtitle = [
      if (topic.confirmed.questions > 0) _counts(l10n, topic.confirmed, basis, sessions: sessions),
      if (topic.unreviewed > 0) l10n.repeatsUnreviewed(topic.unreviewed),
    ].join('\n');

    return Card(
      child: ExpansionTile(
        shape: const Border(),
        title: Text('${topic.name}  ·  ${topic.subject}'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(subtitle),
            if (most)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Chip(
                  visualDensity: VisualDensity.compact,
                  avatar: const Icon(Icons.priority_high, size: 16),
                  label: Text(l10n.repeatsSeenInMost),
                  backgroundColor: theme.colorScheme.secondaryContainer,
                ),
              ),
          ],
        ),
        childrenPadding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.md),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (topic.confirmed.years.isNotEmpty)
            Text(l10n.repeatsByYear(_years(topic.confirmed.years)), style: small),
          if (topic.confirmed.lastSeenYear != null)
            Text(l10n.repeatsLastSeen(topic.confirmed.lastSeenYear!), style: small),
          if (topic.confirmed.inRecentPapers != null)
            Text(l10n.repeatsInRecent(topic.confirmed.inRecentPapers!), style: small),
          for (final pattern in topic.patterns)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(pattern.name),
              subtitle: Text(
                [
                  _counts(l10n, pattern.confirmed, basis, sessions: sessions),
                  if (pattern.confirmed.years.isNotEmpty)
                    l10n.repeatsByYear(_years(pattern.confirmed.years)),
                  if (pattern.confirmed.lastSeenYear != null)
                    l10n.repeatsLastSeen(pattern.confirmed.lastSeenYear!),
                  if (pattern.confirmed.inRecentPapers != null)
                    l10n.repeatsInRecent(pattern.confirmed.inRecentPapers!),
                  if (pattern.unreviewed > 0) l10n.repeatsUnreviewed(pattern.unreviewed),
                ].join('\n'),
              ),
              trailing: pattern.confirmed.questions == 0
                  ? null
                  : TextButton(
                      onPressed: () => startAndOpen(
                        context,
                        () => ref
                            .read(practiceRepositoryProvider)
                            .startPractice(
                              PracticeRequest(examCode: examCode, patternId: pattern.patternId),
                            ),
                      ),
                      child: Text(l10n.repeatsPractise),
                    ),
            ),
          if (ref.watch(appFeaturesProvider).examProfiles)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                onPressed: () => context.push(AppRoutes.topicModels(topic.topicId, topic.name)),
                child: Text(l10n.modelsManage),
              ),
            ),
          if (topic.withoutPattern > 0)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.xs),
              child: Text(l10n.repeatsWithoutPattern(topic.withoutPattern), style: small),
            ),
          if (topic.confirmed.questions > 0)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.play_arrow),
                label: Text(l10n.repeatsPractiseTopic),
                onPressed: () => startAndOpen(
                  context,
                  () => ref
                      .read(practiceRepositoryProvider)
                      .startPractice(PracticeRequest(examCode: examCode, topicId: topic.topicId)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SimilarCard extends ConsumerWidget {
  const _SimilarCard({required this.group, required this.basis, required this.query});
  final RepeatsQuery query;

  final SimilarGroup group;
  final PapersBasis basis;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final small = Theme.of(context).textTheme.bodySmall;
    final heading = group.topicName ?? group.subject ?? l10n.repeatsSimilarUnclassified;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(heading, style: Theme.of(context).textTheme.titleSmall),
            Text(switch (group.evidence) {
              'same_stem' => l10n.repeatSameStem,
              'successive_percent' => l10n.repeatPercent,
              'author_stance' => l10n.repeatStance,
              _ => l10n.repeatWording,
            }),
            Text(
              [
                l10n.repeatsSimilarPapers(group.papers, basis.total),
                if (group.years.isNotEmpty) group.years.join(', '),
              ].join(' · '),
              style: small,
            ),
            if (group.evidence != 'same_stem' && group.questions.any((q) => q.verified))
              TextButton.icon(
                icon: const Icon(Icons.play_arrow),
                label: Text(l10n.tryFreshVariant),
                onPressed: () => startAndOpen(
                  context,
                  () => ref
                      .read(practiceRepositoryProvider)
                      .startPractice(
                        PracticeRequest(
                          count: 1,
                          freshVariantIds: group.questions
                              .where((q) => q.verified)
                              .map((q) => q.questionId)
                              .take(200)
                              .toList(),
                        ),
                      ),
                ),
              ),
            for (final q in group.questions)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  displayText(q.stemExcerpt),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(
                  [
                    q.documentFilename,
                    if (q.questionNumber != null) l10n.questionNumberLabel(q.questionNumber!),
                    if (q.examYear != null) '${q.examYear}',
                  ].join(' · '),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.question(q.questionId)),
              ),
            for (final q in group.questions.skip(1))
              ListTile(
                title: Text('${group.questions.first.documentFilename} ↔ ${q.documentFilename}'),
                subtitle: Text(q.reviewedWithFirst ? l10n.methodConfirmed : l10n.compareMethods),
                onTap: () => showDialog<void>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(l10n.compareMethods),
                    content: SizedBox(
                      width: 720,
                      child: SingleChildScrollView(
                        child: LayoutBuilder(
                          builder: (context, size) {
                            final examples = [
                              for (final item in [group.questions.first, q])
                                _ComparisonExample(item: item),
                            ];
                            return size.maxWidth >= 580
                                ? Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    spacing: AppSpacing.md,
                                    children: [
                                      for (final example in examples) Expanded(child: example),
                                    ],
                                  )
                                : Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    spacing: AppSpacing.md,
                                    children: examples,
                                  );
                          },
                        ),
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: Text(MaterialLocalizations.of(ctx).closeButtonLabel),
                      ),
                    ],
                  ),
                ),
                trailing:
                    query.scope != 'mine' ||
                        (q.documentId != null && group.questions.first.documentId == q.documentId)
                    ? const Icon(Icons.compare_arrows)
                    : PopupMenuButton<bool>(
                        onSelected: (agrees) async {
                          try {
                            await ref
                                .read(insightsRepositoryProvider)
                                .reviewPair(group.questions.first.questionId, q.questionId, agrees);
                            if (context.mounted) ref.invalidate(repeatsProvider(query));
                          } on AppFailure catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(SnackBar(content: Text(uploadErrorMessage(l10n, e))));
                            }
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(value: true, child: Text(l10n.methodConfirmed)),
                          PopupMenuItem(value: false, child: Text(l10n.differentMethod)),
                        ],
                      ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ComparisonExample extends ConsumerWidget {
  const _ComparisonExample({required this.item});
  final SimilarQuestion item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.documentFilename, style: Theme.of(context).textTheme.titleMedium),
        if (item.questionNumber != null) Text(l10n.questionNumberLabel(item.questionNumber!)),
        switch (ref.watch(questionProvider(item.questionId))) {
          AsyncData(:final value) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (value.passage case final passage?) SelectableText(displayText(passage.text)),
              SelectableText(displayText(value.stem)),
              for (final option in value.options)
                Text('(${option.label}) ${displayText(option.text)}'),
            ],
          ),
          AsyncError() => TextButton(
            onPressed: () => ref.invalidate(questionProvider(item.questionId)),
            child: Text(l10n.retry),
          ),
          _ => const LinearProgressIndicator(),
        },
      ],
    );
  }
}

class _RadarTopicCard extends ConsumerWidget {
  const _RadarTopicCard({required this.topic, required this.basis, required this.examCode});

  final RadarTopic topic;
  final RadarBasis basis;
  final String? examCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final small = theme.textTheme.bodySmall;
    final rules = ref.watch(repeatRulesProvider);
    final most =
        basis.shifts >= rules.minPapers && topic.counts.shifts / basis.shifts >= rules.share;
    String years(List<RadarYear> ys) => ys.map((y) => '${y.year}: ${y.shifts}').join(' · ');

    return Card(
      child: ExpansionTile(
        shape: const Border(),
        title: Text('${topic.name}  ·  ${topic.subject}'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.radarInShifts(topic.counts.shifts, basis.shifts, topic.counts.questions)),
            if (most)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Chip(
                  visualDensity: VisualDensity.compact,
                  avatar: const Icon(Icons.priority_high, size: 16),
                  label: Text(l10n.radarSeenInMost),
                  backgroundColor: theme.colorScheme.secondaryContainer,
                ),
              ),
          ],
        ),
        childrenPadding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.md),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (topic.counts.years.isNotEmpty)
            Text(l10n.radarShiftsByYear(years(topic.counts.years)), style: small),
          for (final pattern in topic.patterns)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(pattern.name),
              subtitle: Text(
                l10n.radarInShifts(pattern.counts.shifts, basis.shifts, pattern.counts.questions),
              ),
              trailing: TextButton(
                onPressed: () => startAndOpen(
                  context,
                  () => ref
                      .read(practiceRepositoryProvider)
                      .startPractice(
                        PracticeRequest(examCode: examCode, patternId: pattern.patternId),
                      ),
                ),
                child: Text(l10n.repeatsPractise),
              ),
            ),
        ],
      ),
    );
  }
}
