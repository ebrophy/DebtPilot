import 'package:flutter/material.dart';

import '../../../core/models/simulation_result.dart';
import '../../../core/utils/currency.dart';
import '../../../shared/theme/app_colors.dart';

/// Shows estimated interest savings vs. minimum-only payments.
class InterestSavedBadge extends StatelessWidget {
  const InterestSavedBadge({super.key, required this.result});

  final SimulationResult result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: AppColors.success.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(
              Icons.savings_outlined,
              color: AppColors.success,
              size: 32,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Interest Cost',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    Currency.format(result.totalInterestPaidCents),
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: AppColors.success,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  result.strategyName,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.success,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${result.monthsToDebtFree} months',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
