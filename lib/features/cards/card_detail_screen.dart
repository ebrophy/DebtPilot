import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/models/card_account.dart';
import '../../core/models/promo_transaction.dart';
import '../../core/utils/currency.dart';
import '../../shared/theme/app_colors.dart';
import 'providers/cards_provider.dart';
import 'widgets/promo_countdown.dart';
import 'widgets/rate_badge.dart';

class CardDetailScreen extends ConsumerWidget {
  const CardDetailScreen({super.key, required this.cardId});

  final String cardId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardAsync = ref.watch(cardByIdProvider(cardId));
    final theme = Theme.of(context);
    final now = DateTime.now();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Card Detail'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push('/cards/$cardId/edit'),
          ),
        ],
      ),
      body: cardAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (card) {
          if (card == null) {
            return const Center(child: Text('Card not found'));
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Hero balance card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              card.name,
                              style: theme.textTheme.headlineMedium,
                            ),
                          ),
                          RateBadge(card: card, asOf: now),
                        ],
                      ),
                      if (card.lastFourDigits != null)
                        Text(
                          '••••  ••••  ••••  ${card.lastFourDigits}',
                          style: theme.textTheme.bodyMedium,
                        ),
                      const SizedBox(height: 20),
                      Text('Current Balance', style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 4),
                      Text(
                        Currency.format(card.balanceCents),
                        style: theme.textTheme.displayMedium?.copyWith(
                          color: AppColors.danger,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      if (card.isPromoActive(now)) ...[
                        const SizedBox(height: 12),
                        PromoCountdown(card: card, asOf: now),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Details
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Details', style: theme.textTheme.headlineMedium?.copyWith(fontSize: 16)),
                      const SizedBox(height: 12),
                      _DetailRow('Standard APR', '${card.apr.toStringAsFixed(2)}%'),
                      _DetailRow('Minimum Payment', Currency.format(card.minimumPaymentCents)),
                      _DetailRow('Credit Limit', Currency.format(card.creditLimitCents)),
                      _DetailRow(
                        'Utilization',
                        '${(card.utilizationRatio * 100).toStringAsFixed(1)}%',
                      ),
                      _DetailRow('Statement Close Day', '${card.statementCloseDay}'),
                      if (card.hasPromo) ...[
                        const Divider(height: 24),
                        Text(
                          'Promo Purchases',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.success,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...card.promoTransactions.map((t) {
                          final active = t.isActive(now);
                          final expiryStr =
                              t.expiresAt.toIso8601String().split('T').first;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (t.label != null)
                                  Text(
                                    t.label!,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                _DetailRow(
                                  'Balance',
                                  Currency.format(t.balanceCents),
                                ),
                                _DetailRow(
                                  'Rate',
                                  active
                                      ? '${t.promoApr.toStringAsFixed(2)}% (active)'
                                      : '${t.postPromoApr.toStringAsFixed(2)}% (expired)',
                                ),
                                _DetailRow(
                                  active ? 'Expires' : 'Expired',
                                  expiryStr,
                                ),
                                if (active)
                                  _DetailRow(
                                    'Post-Promo',
                                    '${t.postPromoApr.toStringAsFixed(2)}%',
                                  ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(label, style: theme.textTheme.bodyMedium),
          const Spacer(),
          Text(value, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
