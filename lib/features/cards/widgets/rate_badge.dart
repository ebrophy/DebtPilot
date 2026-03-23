import 'package:flutter/material.dart';

import '../../../core/models/card_account.dart';
import '../../../shared/theme/app_colors.dart';

class RateBadge extends StatelessWidget {
  const RateBadge({super.key, required this.card, required this.asOf});

  final CardAccount card;
  final DateTime asOf;

  @override
  Widget build(BuildContext context) {
    final isPromo = card.isPromoActive(asOf);
    final rate = card.effectiveApr(asOf);
    final color = isPromo ? AppColors.success : AppColors.primary;
    final label = isPromo ? '${rate.toStringAsFixed(2)}% PROMO' : '${rate.toStringAsFixed(2)}% APR';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
