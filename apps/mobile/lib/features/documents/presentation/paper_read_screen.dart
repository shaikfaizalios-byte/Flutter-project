import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_spacing.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../application/paper_providers.dart';
import '../application/documents_providers.dart';
import '../../question_bank/presentation/mark_figure_screen.dart';
import '../../../core/errors/app_failure.dart';
import '../domain/imported_document.dart';
import '../../revision/application/revision_providers.dart';

/// Highlight the stored source line on the very same raster used to choose OCR regions.
Future<void> showSourceRegion(
  BuildContext context,
  String documentId,
  int page,
  PageRegion region,
) => showDialog<void>(
  context: context,
  builder: (ctx) => AlertDialog(
    title: Text(AppLocalizations.of(ctx).markFigurePage(page)),
    content: SizedBox(
      width: 480,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Consumer(
              builder: (ctx, ref, _) => switch (ref.watch(paperPageProvider((documentId, page)))) {
                AsyncData(:final value) => InteractiveViewer(
                  maxScale: 6,
                  child: Stack(
                    children: [
                      Image.memory(value, width: double.infinity, fit: BoxFit.fitWidth),
                      Positioned.fill(
                        child: LayoutBuilder(
                          builder: (_, size) => Stack(
                            children: [
                              Positioned(
                                left: region.box[0] * size.maxWidth,
                                top: region.box[1] * size.maxHeight,
                                width: (region.box[2] - region.box[0]) * size.maxWidth,
                                height: (region.box[3] - region.box[1]) * size.maxHeight,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.deepOrange, width: 2),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                AsyncError() => Text(AppLocalizations.of(ctx).paperPageFailed),
                _ => const LinearProgressIndicator(),
              },
            ),
            SelectableText(region.text),
          ],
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
);

/// A paper exactly as it was uploaded: every page of the original PDF, rendered by the server.
/// Tapping a page opens it full screen to zoom.
class PaperReadScreen extends ConsumerStatefulWidget {
  const PaperReadScreen({
    super.key,
    required this.documentId,
    required this.name,
    required this.pages,
  });

  final String documentId;
  final String name;
  final int pages;

  @override
  ConsumerState<PaperReadScreen> createState() => _PaperReadState();
}

class _PaperReadState extends ConsumerState<PaperReadScreen> {
  String _query = '';

  Future<void> _search() async {
    final l10n = AppLocalizations.of(context);
    var input = _query;
    final term = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.findPdfText),
        content: TextFormField(
          initialValue: _query,
          autofocus: true,
          maxLength: 200,
          textInputAction: TextInputAction.search,
          onChanged: (v) => input = v,
          onFieldSubmitted: (v) => Navigator.pop(ctx, v.trim()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, input.trim()),
            child: Text(l10n.findPdfText),
          ),
        ],
      ),
    );
    if (mounted && term != null) setState(() => _query = term);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final queryKey = (widget.documentId, _query);
    final matches = _query.isEmpty ? null : ref.watch(matchingPagesProvider(queryKey));
    Widget pageList(List<int>? numbers) => ListView.builder(
      key: ValueKey(_query),
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: numbers?.length ?? widget.pages,
      itemBuilder: (context, index) => _PageView(
        documentId: widget.documentId,
        name: widget.name,
        page: numbers?[index] ?? index + 1,
        pages: widget.pages,
      ),
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.paperReadTitle(widget.name)),
        actions: [
          IconButton(onPressed: _search, icon: const Icon(Icons.search), tooltip: l10n.findPdfText),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: Column(
            children: [
              if (_query.isNotEmpty)
                InputChip(label: Text(_query), onDeleted: () => setState(() => _query = '')),
              Expanded(
                child: switch (matches) {
                  null => pageList(null),
                  AsyncData(:final value) when value.isEmpty => Center(
                    child: Text(l10n.noPdfPageMatches),
                  ),
                  AsyncData(:final value) => pageList(value),
                  AsyncError() => Center(
                    child: TextButton(
                      onPressed: () => ref.invalidate(matchingPagesProvider(queryKey)),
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
}

class _PageView extends ConsumerWidget {
  const _PageView({
    required this.documentId,
    required this.name,
    required this.page,
    required this.pages,
  });
  final String name;

  final String documentId;
  final int page;
  final int pages;

  Future<void> _saveCard(BuildContext context, WidgetRef ref, String excerpt) async {
    final l10n = AppLocalizations.of(context);
    var prompt = '';
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.conceptAddToRevision),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SelectableText(excerpt),
              TextField(
                autofocus: true,
                maxLength: 200,
                decoration: InputDecoration(labelText: l10n.recallPrompt),
                onChanged: (v) => prompt = v,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          FilledButton(
            onPressed: () {
              if (prompt.trim().isNotEmpty) Navigator.pop(ctx, prompt.trim());
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    if (result == null || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(revisionRepositoryProvider)
          .addExcerpt(
            documentId: documentId,
            filename: name,
            page: page,
            prompt: result,
            excerpt: excerpt,
          );
      messenger.showSnackBar(SnackBar(content: Text(l10n.saved)));
    } on Object {
      messenger.showSnackBar(SnackBar(content: Text(l10n.revisionSaveError)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final key = (documentId, page);
    final label = l10n.paperPageOf(page, pages);
    final Widget content = switch (ref.watch(paperPageProvider(key))) {
      AsyncData(:final value) => Semantics(
        image: true,
        label: label,
        button: true,
        child: InkWell(
          onTap: () => showDialog<void>(
            context: context,
            builder: (context) => Dialog.fullscreen(
              child: Stack(
                children: [
                  InteractiveViewer(
                    maxScale: 5,
                    child: Center(child: Image.memory(value, gaplessPlayback: true)),
                  ),
                  Positioned(
                    top: AppSpacing.sm,
                    right: AppSpacing.sm,
                    child: IconButton.filledTonal(
                      tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          child: Image.memory(value, width: double.infinity, fit: BoxFit.fitWidth),
        ),
      ),
      AsyncError() => AspectRatio(
        aspectRatio: 1 / 1.414,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.paperPageFailed),
              TextButton(
                onPressed: () => ref.invalidate(paperPageProvider(key)),
                child: Text(l10n.retry),
              ),
            ],
          ),
        ),
      ),
      _ => const AspectRatio(
        aspectRatio: 1 / 1.414, // A4, until the page arrives
        child: Center(child: CircularProgressIndicator()),
      ),
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelLarge),
          const SizedBox(height: AppSpacing.xs),
          Card(clipBehavior: Clip.antiAlias, margin: EdgeInsets.zero, child: content),
          ExpansionTile(
            title: Text(l10n.readStudyText),
            children: [
              Consumer(
                builder: (context, ref, _) => switch (ref.watch(extractedPageProvider(key))) {
                  AsyncData(:final value) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (value.reasons.contains('ocr_unavailable'))
                        Text(l10n.ocrUnavailable)
                      else if (value.reasons.isNotEmpty || value.text.isEmpty)
                        Text(l10n.inspectPage),
                      SelectableText(value.text),
                      if (value.regions.isNotEmpty)
                        ExpansionTile(
                          title: Text(l10n.figuresFromSourceText),
                          children: [
                            for (final region in value.regions)
                              ListTile(
                                title: Text(region.text),
                                trailing: region.text.length > 10000
                                    ? null
                                    : IconButton(
                                        icon: const Icon(Icons.style_outlined),
                                        tooltip: l10n.conceptAddToRevision,
                                        onPressed: () => _saveCard(context, ref, region.text),
                                      ),
                                leading: const Icon(Icons.center_focus_strong),
                                onTap: () => showSourceRegion(context, documentId, page, region),
                              ),
                          ],
                        ),
                    ],
                  ),
                  AsyncError() => TextButton(
                    onPressed: () => ref.invalidate(extractedPageProvider(key)),
                    child: Text(l10n.retry),
                  ),
                  _ => const LinearProgressIndicator(),
                },
              ),
              TextButton.icon(
                icon: const Icon(Icons.crop_free),
                label: Text(l10n.regionOcr),
                onPressed: () async {
                  final repository = ref.read(documentsRepositoryProvider);
                  final region = await Navigator.of(context).push<FigureRegion>(
                    MaterialPageRoute(
                      builder: (_) =>
                          MarkFigureScreen(documentId: documentId, pages: [page], forOcr: true),
                    ),
                  );
                  if (region == null || !context.mounted) return;
                  String found;
                  try {
                    found = await repository.readRegion(documentId, page, region.box);
                  } on AppFailure catch (error) {
                    found = error is ServerFailure && error.code == 'ocr_unavailable'
                        ? l10n.ocrUnavailable
                        : l10n.paperPageFailed;
                  }
                  if (!context.mounted) return;
                  await showDialog<void>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(label),
                      content: SingleChildScrollView(
                        child: SelectableText(found.isEmpty ? l10n.inspectPage : found),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(MaterialLocalizations.of(context).closeButtonLabel),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
