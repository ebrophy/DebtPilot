import 'package:flutter/material.dart';

import '../../../core/models/card_account.dart';
import '../../../core/utils/currency.dart';
import '../../../shared/theme/app_colors.dart';
import 'promo_countdown.dart';
import 'rate_badge.dart';

class CardTile extends StatelessWidget {
  const CardTile({
    super.key,
    required this.card,
    required this.onTap,
    this.onDelete,
  });

  final CardAccount card;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final now = DateTime.now();

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      card.name,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontSize: 18,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (card.lastFourDigits != null)
                    Text(
                      '••••${card.lastFourDigits}',
                      style: theme.textTheme.bodyMedium,
                    ),
                  if (onDelete != null) ...[
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, size: 18),
                      color: AppColors.danger.withOpacity(0.6),
                      onPressed: onDelete,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Balance', style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 2),
                      Text(
                        Currency.format(card.balanceCents),
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.danger,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  RateBadge(card: card, asOf: now),
                ],
              ),
              if (card.isPromoActive(now)) ...[
                const SizedBox(height: 12),
                PromoCountdown(card: card, asOf: now),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
