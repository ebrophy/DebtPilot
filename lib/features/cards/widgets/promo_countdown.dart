import 'package:flutter/material.dart';

import '../../../core/models/card_account.dart';
import '../../../shared/theme/app_colors.dart';

class PromoCountdown extends StatelessWidget {
  const PromoCountdown({super.key, required this.card, required this.asOf});

  final CardAccount card;
  final DateTime asOf;

  @override
  Widget build(BuildContext context) {
    final monthsLeft = card.monthsUntilPromoExpiry(asOf) ?? 0;
    final color = _urgencyColor(monthsLeft);
    final label = monthsLeft <= 0
        ? 'Promo expired!'
        : '$monthsLeft month${monthsLeft == 1 ? '' : 's'} left at ${card.promoApr!.toStringAsFixed(2)}%';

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
        if (card.postPromoApr != null) ...[
          const SizedBox(width: 4),
          Text(
            '→ ${card.postPromoApr!.toStringAsFixed(2)}% after',
            style: TextStyle(
              color: color.withOpacity(0.7),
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
