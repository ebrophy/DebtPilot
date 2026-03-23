import 'package:flutter/material.dart';

import '../../../core/models/card_account.dart';
import '../../../core/models/promo_transaction.dart';
import '../../../shared/theme/app_colors.dart';

/// Shows urgency countdown for the soonest-expiring active promo tranche.
class PromoCountdown extends StatelessWidget {
  const PromoCountdown({super.key, required this.card, required this.asOf});

  final CardAccount card;
  final DateTime asOf;

  @override
  Widget build(BuildContext context) {
    // Find the soonest active tranche to display.
    final activeTranches = card.promoTransactions
        .where((t) => t.isActive(asOf) && t.balanceCents > 0)
        .toList()
      ..sort((a, b) => a.expiresAt.compareTo(b.expiresAt));

    if (activeTranches.isEmpty) return const SizedBox.shrink();

    final soonest = activeTranches.first;
    final monthsLeft = soonest.monthsUntilExpiry(asOf);
    final color = _urgencyColor(monthsLeft);

    final label = monthsLeft <= 0
        ? 'Promo expired!'
        : '$monthsLeft month${monthsLeft == 1 ? '' : 's'} left at '
            '${soonest.promoApr.toStringAsFixed(2)}%';

    // Show count of additional active tranches if more than one.
    final extraCount = activeTranches.length - 1;

    return Row(
      children: [
        Icon(Icons.timer_outlined, size: 16, color: color),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          '→ ${soonest.postPromoApr.toStringAsFixed(2)}% after',
          style: TextStyle(
            color: color.withValues(alpha: 0.7),
            fontSize: 12,
          ),
        ),
        if (extraCount > 0) ...[
          const SizedBox(width: 6),
          Text(
            '+$extraCount more',
            style: TextStyle(
              color: color.withValues(alpha: 0.6),
              fontSize: 12,
            ),
          ),
        ],
      ],
    );
  }

  Color _urgencyColor(int monthsLeft) {
    if (monthsLeft <= 1) return AppColors.danger;
    if (monthsLeft <= 3) return AppColors.warning;
    return AppColors.success;
  }
}
