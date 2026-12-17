import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../app/theme/app_spacing.dart';
import '../../../core/config/app_config.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../../../core/utils/app_log.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_card.dart';
import '../../../core/utils/external_links.dart';
import '../../ai/application/ai_providers.dart';
import '../application/play_purchases.dart';
import '../application/web_payments.dart';
import '../data/plus_repository.dart';

/// PrepLoop Plus: what it includes, the account's status and this month's AI use. Bought with
/// Google Play in the Android app (prices from Play) or with Paytm on the website (price from the
/// server); a development server offers a free test subscription instead.
class PlusScreen extends ConsumerStatefulWidget {
  const PlusScreen({super.key});

  @override
  ConsumerState<PlusScreen> createState() => _PlusScreenState();
}

class _PlusScreenState extends ConsumerState<PlusScreen> {
  bool _busy = false;

  Future<void> _change(Future<PlusStatus> Function(PlusRepository repo) action) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      await action(ref.read(plusRepositoryProvider));
      ref
        ..invalidate(plusStatusProvider)
        // AI panels unlock (or lock) with the subscription.
        ..invalidate(aiStatusProvider);
    } on Object catch (error, stack) {
      if (error is! AppFailure) {
        logError('Changing the Plus test subscription failed', error, stack);
      }
      messenger.showSnackBar(SnackBar(content: Text(l10n.plusChangeFailed)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = ref.watch(plusStatusProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.plusTitle)),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: switch (status) {
            AsyncData(:final value) => _PlusDetails(
              status: value,
              busy: _busy,
              onStartTest: () => _change((repo) => repo.startTest()),
              onEndTest: () => _change((repo) => repo.endTest()),
            ),
            AsyncError() => EmptyState(
              icon: Icons.cloud_off,
              title: l10n.plusLoadFailed,
              action: OutlinedButton(
                onPressed: () => ref.invalidate(plusStatusProvider),
                child: Text(l10n.retry),
              ),
            ),
            _ => const Center(child: CircularProgressIndicator()),
          },
        ),
      ),
    );
  }
}

class _PlusDetails extends ConsumerWidget {
  const _PlusDetails({
    required this.status,
    required this.busy,
    required this.onStartTest,
    required this.onEndTest,
  });

  final PlusStatus status;
  final bool busy;
  final VoidCallback onStartTest;
  final VoidCallback onEndTest;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    String date(DateTime d) => DateFormat.yMMMd(locale).format(d.toLocal());
    final aiOn = ref.watch(aiStatusProvider).value?.enabled ?? false;
    final s = status;
    final web = ref.watch(webPaymentsSupportedProvider) ? s.webOffer : null;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        SectionCard(
          icon: Icons.workspace_premium_outlined,
          title: l10n.plusStatusTitle,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.active && s.activeUntil != null
                    ? l10n.plusActiveUntil(date(s.activeUntil!))
                    : l10n.plusInactive,
                style: theme.textTheme.titleMedium,
              ),
              if (s.active && s.source == PlusSource.test)
                Text(l10n.plusTestLabel, style: TextStyle(color: theme.colorScheme.tertiary)),
              if (s.active && s.source == PlusSource.operator) Text(l10n.plusOperatorLabel),
              if (s.active && s.source == PlusSource.play) ...[
                if (ref.watch(playPurchaseControllerProvider).notice == PurchaseNotice.added)
                  Text(l10n.plusPurchaseAdded, style: TextStyle(color: theme.colorScheme.primary)),
                Text(l10n.plusPlayLabel),
                TextButton.icon(
                  icon: const Icon(Icons.open_in_new),
                  label: Text(l10n.plusManageInPlay),
                  onPressed: () => ref.read(linkOpenerProvider)(playSubscriptionsUri),
                ),
              ],
              if (s.active && s.source == PlusSource.web) Text(l10n.plusWebLabel),
              const SizedBox(height: AppSpacing.sm),
              if (s.active && s.source == PlusSource.test)
                OutlinedButton(onPressed: busy ? null : onEndTest, child: Text(l10n.plusEndTest))
              else if (!s.active && s.testMode) ...[
                FilledButton.icon(
                  icon: const Icon(Icons.science_outlined),
                  label: Text(l10n.plusStartTest(plusTestDays)),
                  onPressed: busy ? null : onStartTest,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(l10n.plusTestExplained, style: theme.textTheme.bodySmall),
              ] else if (web != null && (!s.active || s.source == PlusSource.web))
                _WebOfferPanel(offer: web, extending: s.active)
              else if (!s.active && s.purchasesAvailable && s.playAccountId != null)
                _PlayOffers(accountId: s.playAccountId!)
              else if (!s.active)
                Text(l10n.plusNotForSaleYet, style: theme.textTheme.bodySmall),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SectionCard(
          icon: Icons.auto_awesome,
          title: l10n.plusIncludesTitle,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final feature in [
                l10n.plusFeatureQuickAnswers,
                l10n.plusFeatureExplanations,
                l10n.plusFeatureQuestions,
                l10n.plusFeaturePaperTopics,
                l10n.plusFeatureTopicDraft,
                l10n.plusFeatureLessons,
              ])
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  leading: Icon(Icons.check_circle_outline, color: theme.colorScheme.primary),
                  title: Text(feature),
                ),
              Text(
                s.aiAllowancePeriod == 'purchase' || (!s.active && s.webOffer != null)
                    ? l10n.plusPurchaseAllowance(300)
                    : l10n.plusAllowance(s.aiMonthlyAllowance),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(l10n.plusAiLabelled, style: theme.textTheme.bodySmall),
              if (!aiOn) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(l10n.plusAiOffOnServer, style: TextStyle(color: theme.colorScheme.error)),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SectionCard(
          icon: Icons.data_usage,
          title: s.aiAllowancePeriod == 'purchase'
              ? l10n.plusPurchaseUsageTitle
              : l10n.plusUsageTitle,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.plusUsage(s.aiUsedThisMonth, s.aiMonthlyAllowance)),
              const SizedBox(height: AppSpacing.xs),
              LinearProgressIndicator(
                value: (s.aiUsedThisMonth / s.aiMonthlyAllowance).clamp(0, 1).toDouble(),
                semanticsLabel: l10n.plusUsage(s.aiUsedThisMonth, s.aiMonthlyAllowance),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                s.aiAllowancePeriod == 'purchase'
                    ? l10n.plusPurchaseEnds(date(s.periodResetsAt))
                    : l10n.plusResets(date(s.periodResetsAt)),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SectionCard(
          icon: Icons.school_outlined,
          title: l10n.plusFreeTitle,
          child: Text(l10n.plusFreeMessage),
        ),
      ],
    );
  }
}

/// Google Play's subscription page, where the learner cancels or changes the plan.
final playSubscriptionsUri = Uri.parse('https://play.google.com/store/account/subscriptions');

/// The Plus subscriptions Google Play offers, with Play's own prices, plus restore.
class _PlayOffers extends ConsumerWidget {
  const _PlayOffers({required this.accountId});

  final String accountId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final purchase = ref.watch(playPurchaseControllerProvider);
    final controller = ref.read(playPurchaseControllerProvider.notifier);
    final notice = switch (purchase.notice) {
      PurchaseNotice.pending => l10n.plusPurchasePending,
      PurchaseNotice.added => l10n.plusPurchaseAdded,
      PurchaseNotice.refused => l10n.plusPurchaseRefused,
      PurchaseNotice.failed => l10n.plusPurchaseFailed,
      PurchaseNotice.none => null,
    };
    return switch (ref.watch(playOffersProvider)) {
      AsyncData(value: final offers) when offers.isEmpty => Text(
        l10n.plusPlayOnly,
        style: theme.textTheme.bodySmall,
      ),
      AsyncData(value: final offers) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final offer in offers)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(offer.title),
              subtitle: Text(offer.price),
              trailing: FilledButton(
                onPressed: purchase.busy ? null : () => controller.buy(offer, accountId: accountId),
                child: Text(l10n.plusSubscribe),
              ),
            ),
          if (notice != null) Text(notice, style: theme.textTheme.bodySmall),
          TextButton(
            onPressed: purchase.busy ? null : () => controller.restore(accountId: accountId),
            child: Text(l10n.plusRestore),
          ),
          Text(l10n.plusPlayTerms, style: theme.textTheme.bodySmall),
        ],
      ),
      AsyncError() => Text(l10n.plusPlayUnavailable, style: theme.textTheme.bodySmall),
      _ => const LinearProgressIndicator(),
    };
  }
}

/// Plus paid on the website (Paytm or Razorpay): one payment, a set number of days, no
/// renewal.
class _WebOfferPanel extends ConsumerStatefulWidget {
  const _WebOfferPanel({required this.offer, required this.extending});

  final WebOffer offer;

  /// Plus is already on: paying adds the days after it ends.
  final bool extending;

  @override
  ConsumerState<_WebOfferPanel> createState() => _WebOfferPanelState();
}

class _WebOfferPanelState extends ConsumerState<_WebOfferPanel> {
  bool _busy = false;

  Future<void> _pay() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      final order = await ref.read(plusRepositoryProvider).startWebPayment();
      final uri = paymentPageUri(ref.read(appConfigProvider), order.payPath);
      if (!await ref.read(paymentPageOpenerProvider)(uri)) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.plusWebPayFailed)));
      }
    } on Object catch (error, stack) {
      if (error is! AppFailure) logError('Starting a website payment failed', error, stack);
      messenger.showSnackBar(SnackBar(content: Text(l10n.plusWebPayFailed)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final offer = widget.offer;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.plusWebPrice(offer.price, offer.days), style: theme.textTheme.titleSmall),
        const SizedBox(height: AppSpacing.xs),
        FilledButton.icon(
          icon: const Icon(Icons.payments_outlined),
          label: Text(
            widget.extending
                ? l10n.plusWebPayMore(offer.days, offer.providerName)
                : l10n.plusWebPay(offer.providerName),
          ),
          onPressed: _busy ? null : _pay,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(l10n.plusWebTerms(offer.days, offer.providerName), style: theme.textTheme.bodySmall),
        if (offer.testPayments)
          Text(
            l10n.plusWebTestPayments,
            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.tertiary),
          ),
      ],
    );
  }
}
