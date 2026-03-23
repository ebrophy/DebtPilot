import 'package:flutter/material.dart';

import '../../../core/models/simulation_result.dart';
import '../../../core/utils/currency.dart';
import '../../../shared/theme/app_colors.dart';

class DebtSummaryCard extends StatelessWidget {
  const DebtSummaryCard({
    super.key,
    required this.totalDebtCents,
    required this.cardCount,
    this.result,
  });

  final int totalDebtCents;
  final int cardCount;
  final SimulationResult? result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final monthsToFree = result?.monthsToDebtFree;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total Debt', style: theme.textTheme.bodyMedium),
            const SizedBox(height: 4),
            Text(
              Currency.format(totalDebtCents),
              style: theme.textTheme.displayLarge?.copyWith(
                color: AppColors.danger,
                fontSize: 40,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _Stat(
                  label: 'Cards',
                  value: '$cardCount',
                ),
                const SizedBox(width: 24),
                if (monthsToFree != null)
                  _Stat(
                    label: 'Debt-free in',
                    value: _formatMonths(monthsToFree),
                    color: AppColors.success,
                  ),
                if (result != null && result!.allPromosCleared) ...[
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.success.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.check_circle_outline,
                            size: 14, color: AppColors.success),
                        SizedBox(width: 4),
                        Text(
                          'Promos safe',
                          style: TextStyle(
                            color: AppColors.success,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatMonths(int months) {
    if (months < 12) return '$months mo';
    final years = months ~/ 12;
    final rem = months % 12;
    if (rem == 0) return '${years}y';
    return '${years}y ${rem}mo';
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 2),
        Text(
          value,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
