import 'package:flutter/material.dart';

import '../../../core/models/payment_schedule.dart';
import '../../../core/utils/currency.dart';
import '../../../shared/theme/app_colors.dart';

class NextPaymentCard extends StatelessWidget {
  const NextPaymentCard({super.key, required this.month});

  final MonthlyPayment month;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final payments = month.cardPayments.where((p) => p.paymentCents > 0).toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.payment, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Pay This Month',
                  style: theme.textTheme.headlineMedium?.copyWith(fontSize: 16),
                ),
                const Spacer(),
                Text(
                  Currency.format(month.totalPaidCents),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: AppColors.primary,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 8),
            for (final payment in payments) ...[
              _PaymentRow(payment: payment),
              if (payment != payments.last) const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }
}

class _PaymentRow extends StatelessWidget {
  const _PaymentRow({required this.payment});

  final CardPayment payment;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(payment.cardName, style: theme.textTheme.bodyLarge),
              if (payment.isMinimumOnly)
                Text(
                  'Minimum only',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11),
                ),
            ],
          ),
        ),
        Text(
          Currency.format(payment.paymentCents),
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: payment.isMinimumOnly
                ? AppColors.textSecondary
                : AppColors.primary,
          ),
        ),
      ],
    );
  }
}
