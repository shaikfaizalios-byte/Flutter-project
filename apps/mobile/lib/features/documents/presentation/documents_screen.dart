import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../ai/application/ai_providers.dart';
import '../../../app/app_features.dart';
import '../../../app/routes.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/errors/app_failure.dart';
import '../../exams/application/exam_catalog_controller.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../../../core/utils/app_log.dart';
import '../../../core/widgets/empty_state.dart';
import '../../concepts/domain/concept.dart';
import '../application/documents_providers.dart';
import '../domain/imported_document.dart';
import '../domain/paper_source.dart';
import '../../../core/utils/external_links.dart';
import 'import_progress.dart';
import '../../exams/application/active_exam.dart';
import '../../exams/presentation/exam_builder_screen.dart';
import '../../study_plan/application/study_profile_controller.dart';
import '../../../core/database/app_database.dart';
import '../../exams/application/syllabus_prompt.dart';
import '../../settings/application/app_preferences.dart';

/// Lists imported PDFs with live processing status, and imports new ones.
class DocumentsScreen extends ConsumerWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final documents = ref.watch(documentListProvider);
    final upload = ref.watch(uploadControllerProvider);

    ref.listen(uploadControllerProvider, (_, next) {
      final messenger = ScaffoldMessenger.of(context);
      switch (next) {
        case UploadSucceeded():
          messenger.showSnackBar(SnackBar(content: Text(l10n.importDone)));
          ref.read(uploadControllerProvider.notifier).reset();
        case UploadFailed(:final failure):
          messenger.showSnackBar(SnackBar(content: Text(uploadErrorMessage(l10n, failure))));
          ref.read(uploadControllerProvider.notifier).reset();
        case UploadIdle() || UploadInProgress():
          break;
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.documentsTitle),
        actions: [
          if (ref.watch(paperSourcesProvider).value case final sources? when sources.isNotEmpty)
            TextButton.icon(
              icon: const Icon(Icons.travel_explore),
              label: Text(l10n.paperSourcesButton),
              onPressed: () => _showPaperSources(context, sources),
            ),
        ],
      ),
      floatingActionButton: upload is UploadInProgress
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _startImport(context, ref),
              icon: const Icon(Icons.upload_file),
              label: Text(l10n.documentsImport),
            ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: Column(
            children: [
              if (upload case UploadInProgress(:final filename, :final progress))
                _UploadBanner(filename: filename, progress: progress),
              Expanded(
                child: switch (documents) {
                  AsyncData(:final value) when value.isEmpty => EmptyState(
                    icon: Icons.picture_as_pdf_outlined,
                    title: l10n.documentsEmptyTitle,
                    message: l10n.documentsEmptyMessage,
                    action: ref.watch(activeExamProvider) == null ? null : const _SampleOffer(),
                  ),
                  AsyncData(:final value) => RefreshIndicator(
                    onRefresh: () => ref.refresh(documentListProvider.future),
                    child: ListView.separated(
                      padding: const EdgeInsets.only(bottom: 88),
                      itemCount: value.length,
                      separatorBuilder: (context, index) => const Divider(height: 1),
                      itemBuilder: (context, index) => _DocumentTile(document: value[index]),
                    ),
                  ),
                  AsyncError(:final error) => EmptyState(
                    icon: _isConnectivity(error) ? Icons.cloud_off : Icons.error_outline,
                    title: _isConnectivity(error)
                        ? l10n.documentsOfflineTitle
                        : l10n.documentsLoadError,
                    message: _isConnectivity(error) ? l10n.documentsOfflineMessage : null,
                    action: OutlinedButton(
                      onPressed: () => ref.invalidate(documentListProvider),
                      child: Text(l10n.retry),
                    ),
                  ),
                  _ => const Center(child: CircularProgressIndicator()),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  static bool _isConnectivity(Object error) =>
      error is NetworkFailure ||
      error is TimeoutFailure ||
      (error is ServerFailure && error.statusCode == 503);

  /// Before the first paper of an exam: offer to import its syllabus, so topics are in place
  /// to sort questions and track revision. Returns false when the learner went to do that.
  Future<bool> _syllabusFirst(BuildContext context, WidgetRef ref, String exam) async {
    final db = ref.read(appDatabaseProvider);
    try {
      if (await syllabusSkipped(db, exam)) return true;
      final topics = await ref.read(examTopicsProvider(exam).future);
      if (topics.any((t) => t.own)) return true;
    } on Object catch (error, stack) {
      logError('Checking the syllabus failed', error, stack);
      return true; // offline or similar: don't block importing
    }
    if (!context.mounted) return false;
    final l10n = AppLocalizations.of(context);
    final name = ref.read(examNameProvider(exam));
    final choice = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.syllabusPromptTitle(name)),
        content: Text(l10n.syllabusPromptMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.syllabusPromptSkip),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.syllabusImport),
          ),
        ],
      ),
    );
    if (choice == null || !context.mounted) return false;
    if (choice) {
      unawaited(context.push(AppRoutes.examTopics(exam, importSyllabus: true)));
      return false;
    }
    await skipSyllabus(db, exam);
    return true;
  }

  Future<void> _startImport(BuildContext context, WidgetRef ref) async {
    final UploadSource? source;
    try {
      source = await ref.read(pdfPickerProvider)();
    } on Object catch (error, stack) {
      logError('Picking a PDF failed', error, stack);
      return;
    }
    if (source == null || !context.mounted) return;
    final choice = await showModalBottomSheet<_ImportChoice>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => _ImportSheet(filename: source!.name),
    );
    if (choice == null || !context.mounted) return;
    final uploader = ref.read(uploadControllerProvider.notifier);
    if (choice.examCode case final exam?) {
      if (!await _syllabusFirst(context, ref, exam) || !context.mounted) return;
      if (ref.read(activeExamProvider) != exam) {
        final activeChoice = ref.read(activeExamChoiceProvider.notifier);
        final exams = ref.read(studyProfileProvider).examCodes;
        if (!exams.contains(exam)) {
          await ref.read(studyProfileProvider.notifier).setExamCodes([...exams, exam]);
        }
        await activeChoice.choose(exam);
      }
    }
    await uploader.upload(source, examCode: choice.examCode, language: choice.language);
  }
}

/// User-facing message for an upload failure, based on the server's error code.
String uploadErrorMessage(AppLocalizations l10n, AppFailure failure) => switch (failure) {
  NetworkFailure() || TimeoutFailure() => l10n.uploadErrorOffline,
  ServerFailure(code: 'file_too_large') => l10n.uploadErrorTooLarge,
  ServerFailure(code: 'unsupported_file_type') => l10n.uploadErrorNotPdf,
  ServerFailure(code: 'encrypted_pdf') => l10n.uploadErrorEncrypted,
  ServerFailure(code: 'invalid_pdf') => l10n.uploadErrorInvalid,
  ServerFailure(code: 'too_many_pages') => l10n.uploadErrorTooManyPages,
  ServerFailure(code: 'empty_file') => l10n.uploadErrorEmpty,
  ServerFailure(code: 'rate_limited') => l10n.uploadErrorRateLimited,
  ServerFailure(statusCode: 503) => l10n.uploadErrorOffline,
  _ => l10n.uploadErrorGeneric,
};

class _UploadBanner extends ConsumerWidget {
  const _UploadBanner({required this.filename, required this.progress});

  final String filename;
  final double progress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: const EdgeInsets.all(AppSpacing.md),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(l10n.importUploading(filename))),
                TextButton(
                  onPressed: ref.read(uploadControllerProvider.notifier).cancel,
                  child: Text(l10n.cancel),
                ),
              ],
            ),
            LinearProgressIndicator(value: progress),
          ],
        ),
      ),
    );
  }
}

class _ImportChoice {
  const _ImportChoice(this.examCode, this.language);

  final String? examCode;
  final ContentLanguage language;
}

class _ImportSheet extends ConsumerStatefulWidget {
  const _ImportSheet({required this.filename});

  final String filename;

  @override
  ConsumerState<_ImportSheet> createState() => _ImportSheetState();
}

class _ImportSheetState extends ConsumerState<_ImportSheet> {
  String? _exam;

  ContentLanguage? _language;

  @override
  void initState() {
    super.initState();
    _exam = ref.read(activeExamProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    _language ??= ref
        .read(appPreferencesProvider)
        .contentLanguageFor(Localizations.localeOf(context));

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.importSheetTitle(widget.filename),
              style: theme.textTheme.titleLarge,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(l10n.prepareExam, style: theme.textTheme.labelLarge),
            DropdownButton<String>(
              isExpanded: true,
              value: _exam ?? '',
              items: [
                DropdownMenuItem(value: '', child: Text(l10n.studyPdf)),
                DropdownMenuItem(value: '+', child: Text(l10n.examsCreateOwn)),
                for (final exam in ref.watch(examCatalogProvider))
                  DropdownMenuItem(value: exam.code, child: Text(exam.shortName)),
                if (_exam != null && !ref.watch(examCatalogProvider).any((e) => e.code == _exam))
                  DropdownMenuItem(value: _exam, child: Text(_exam!)),
              ],
              onChanged: (v) async {
                if (v == '+') {
                  final created = await createCustomExam(context, ref);
                  if (created != null && mounted) setState(() => _exam = created.code);
                } else {
                  setState(() => _exam = v == '' ? null : v);
                }
              },
            ),
            const SizedBox(height: AppSpacing.md),
            Text(l10n.fieldContentLanguage, style: theme.textTheme.labelLarge),
            const SizedBox(height: AppSpacing.sm),
            if (ref.watch(appFeaturesProvider).examProfiles)
              DropdownButton<ContentLanguage>(
                isExpanded: true,
                value: _language,
                onChanged: (value) => setState(() => _language = value),
                items: [
                  for (final language in ContentLanguage.all)
                    DropdownMenuItem(
                      value: language,
                      child: Text(contentLanguageName(l10n, language)),
                    ),
                ],
              )
            else
              SegmentedButton<ContentLanguage>(
                segments: contentLanguageSegments(l10n, current: _language),
                selected: {_language!},
                onSelectionChanged: (s) => setState(() => _language = s.first),
              ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.cancel)),
                const SizedBox(width: AppSpacing.sm),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(_ImportChoice(_exam, _language!)),
                  child: Text(l10n.importUpload),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DocumentTile extends ConsumerWidget {
  const _DocumentTile({required this.document});

  final ImportedDocument document;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final language = contentLanguageName(l10n, document.language);
    final canSummarize = ref.watch(aiStatusProvider).value?.enabled ?? false;
    final profiles = ref.watch(appFeaturesProvider).examProfiles;

    final statusText = importStatusText(l10n, document);
    final statusColor = switch (document.status) {
      DocumentStatus.queued => theme.colorScheme.onSurfaceVariant,
      DocumentStatus.failed => theme.colorScheme.error,
      _ => theme.colorScheme.primary,
    };
    final finding =
        document.status == DocumentStatus.completed && document.segmentationStatus == 'pending';

    return ListTile(
      onTap: document.status == DocumentStatus.failed
          ? null
          : () =>
                showPaperActions(context, document, canSummarize: canSummarize, profiles: profiles),
      leading: Icon(
        document.status == DocumentStatus.failed ? Icons.error_outline : Icons.picture_as_pdf,
        color: statusColor,
      ),
      title: Text(document.filename, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (document.isSample)
            Text(
              l10n.samplePaperLabel,
              style: TextStyle(color: Theme.of(context).colorScheme.tertiary),
            ),
          if (document.collection case final name?) Text(name),
          Text(
            '${document.examCode == null ? l10n.studyPdf : ref.watch(examNameProvider(document.examCode!))} · $language · '
            '${l10n.documentPages(document.pageCount)}',
          ),
          Text(statusText, style: TextStyle(color: statusColor)),
          if (document.status.isActive || finding)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.xs),
              child: LinearProgressIndicator(value: importProgressValue(document)),
            ),
          if (document.needsReviewCount > 0)
            Row(
              children: [
                Icon(Icons.flag_outlined, size: 16, color: theme.colorScheme.tertiary),
                const SizedBox(width: AppSpacing.xs),
                Text(l10n.documentNeedsReview(document.needsReviewCount)),
              ],
            ),
          if (document.status == DocumentStatus.failed)
            Text(switch (document.errorCode) {
              'processing_timeout' => l10n.documentErrorTimeout,
              'source_file_missing' => l10n.documentErrorSourceMissing,
              _ => l10n.documentErrorGeneric,
            }),
        ],
      ),
      isThreeLine: true,
      trailing: PopupMenuButton<String>(
        tooltip: l10n.documentOptions(document.filename),
        onSelected: (action) =>
            action == 'collection' ? _file(context, ref) : _confirmDelete(context, ref),
        itemBuilder: (context) => [
          PopupMenuItem(value: 'collection', child: Text(l10n.studyCollection)),
          PopupMenuItem(value: 'delete', child: Text(l10n.conceptDelete)),
        ],
      ),
    );
  }

  Future<void> _file(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    var name = document.collection ?? '';
    final chosen = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.studyCollection),
        content: TextFormField(
          initialValue: name,
          maxLength: 100,
          autofocus: true,
          onChanged: (v) => name = v,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, name), child: Text(l10n.save)),
        ],
      ),
    );
    if (chosen == null || !context.mounted) return;
    try {
      await ref.read(documentsRepositoryProvider).setCollection(document.id, chosen);
      if (context.mounted) ref.invalidate(documentListProvider);
    } on AppFailure catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(uploadErrorMessage(l10n, e))));
      }
    }
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.documentDeleteTitle),
        content: Text(l10n.documentDeleteMessage(document.filename)),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.conceptDelete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ref.read(documentListProvider.notifier).delete(document.id);
      messenger.showSnackBar(SnackBar(content: Text(l10n.documentDeleted)));
    } on AppFailure catch (failure) {
      messenger.showSnackBar(SnackBar(content: Text(uploadErrorMessage(l10n, failure))));
    }
  }
}

/// What to do with a paper: solve its questions, read it as uploaded, or review what was read.
Future<void> showPaperActions(
  BuildContext context,
  ImportedDocument document, {
  required bool canSummarize,
  bool profiles = false,
}) {
  final l10n = AppLocalizations.of(context);
  final router = GoRouter.of(context);
  final canSolve =
      document.canReview && document.segmentationStatus != 'pending' && document.questionsFound > 0;
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheet) {
      void open(String location) {
        Navigator.of(sheet).pop();
        router.push(location);
      }

      return SafeArea(
        child: ListView(
          shrinkWrap: true, // scrolls on short screens
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.sm),
              child: Text(
                l10n.paperActionsTitle(document.filename),
                style: Theme.of(sheet).textTheme.titleMedium,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.edit_note),
              title: Text(l10n.paperSolve),
              subtitle: Text(
                canSolve ? l10n.paperSolveHint(document.questionsFound) : l10n.paperSolveNotReady,
              ),
              enabled: canSolve,
              onTap: () => open(AppRoutes.paperSolve(document.id, document.filename)),
            ),
            ListTile(
              leading: const Icon(Icons.chrome_reader_mode_outlined),
              title: Text(l10n.paperRead),
              subtitle: Text(l10n.paperReadHint),
              enabled: document.pageCount > 0,
              onTap: () =>
                  open(AppRoutes.paperRead(document.id, document.filename, document.pageCount)),
            ),
            if (canSummarize && document.examCode != null)
              ListTile(
                leading: const Icon(Icons.summarize_outlined),
                title: Text(l10n.paperSummarize),
                subtitle: Text(l10n.paperSummarizeHint),
                enabled: document.canReview,
                onTap: () => open(
                  AppRoutes.paperSummary(document.id, document.filename, document.examCode!),
                ),
              ),
            if (profiles)
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: Text(l10n.paperDetailsTitle),
                subtitle: Text(l10n.paperDetailsHint),
                enabled: document.canReview,
                onTap: () => open(AppRoutes.paperDetails(document.id, document.filename)),
              ),
            ListTile(
              leading: const Icon(Icons.fact_check_outlined),
              title: Text(l10n.paperReview),
              subtitle: Text(l10n.paperReviewHint),
              enabled: document.canReview,
              onTap: () => open(AppRoutes.documentReview(document.id)),
            ),
          ],
        ),
      );
    },
  );
}

/// For a learner with no papers: PrepLoop's made-up sample papers, to try the app first.
class _SampleOffer extends ConsumerStatefulWidget {
  const _SampleOffer();

  @override
  ConsumerState<_SampleOffer> createState() => _SampleOfferState();
}

class _SampleOfferState extends ConsumerState<_SampleOffer> {
  bool _busy = false;

  Future<void> _add() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      await ref.read(documentListProvider.notifier).addSamples();
      messenger.showSnackBar(SnackBar(content: Text(l10n.samplePapersAdded)));
    } on Object catch (error, stack) {
      if (error is! AppFailure) logError('Adding sample papers failed', error, stack);
      messenger.showSnackBar(SnackBar(content: Text(l10n.samplePapersFailed)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Column(
      children: [
        OutlinedButton.icon(
          icon: const Icon(Icons.auto_stories_outlined),
          label: Text(l10n.samplePapersTry),
          onPressed: _busy ? null : _add,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.samplePapersExplained,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}

/// The official pages for the current exam's papers; each opens in the browser.
Future<void> _showPaperSources(BuildContext context, List<PaperSource> sources) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheet) => _PaperSourcesSheet(sources: sources),
    );

class _PaperSourcesSheet extends ConsumerWidget {
  const _PaperSourcesSheet({required this.sources});

  final List<PaperSource> sources;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Text(l10n.paperSourcesTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.xs),
          Text(l10n.paperSourcesHint, style: theme.textTheme.bodySmall),
          for (final source in sources)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.open_in_new),
              title: Text(source.title),
              subtitle: Text(
                '${source.offers}\n'
                '${l10n.paperSourcesChecked(source.publisher, DateFormat.yMMMd(locale).format(source.checkedOn.toLocalDateTime()))}',
              ),
              isThreeLine: true,
              onTap: () async {
                final messenger = ScaffoldMessenger.of(context);
                final opened = await ref.read(linkOpenerProvider)(source.url);
                if (!opened) {
                  messenger.showSnackBar(SnackBar(content: Text(l10n.paperSourcesOpenFailed)));
                }
              },
            ),
        ],
      ),
    );
  }
}
