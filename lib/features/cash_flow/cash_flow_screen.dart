import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/cash_flow.dart';
import '../../core/utils/currency.dart';
import '../../shared/theme/app_colors.dart';
import '../../shared/widgets/currency_input.dart';
import 'providers/cash_flow_provider.dart';

class CashFlowScreen extends ConsumerStatefulWidget {
  const CashFlowScreen({super.key});

  @override
  ConsumerState<CashFlowScreen> createState() => _CashFlowScreenState();
}

class _CashFlowScreenState extends ConsumerState<CashFlowScreen> {
  final _formKey = GlobalKey<FormState>();

  int _incomeCents = 0;
  int _fixedCents = 0;
  int _variableCents = 0;
  int _debtBudgetCents = 0;
  bool _isSaving = false;

  @override
  Widget build(BuildContext context) {
    final cashFlowAsync = ref.watch(cashFlowProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Cash Flow')),
      body: cashFlowAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (existing) {
          // Seed values on first load
          if (existing != null && _incomeCents == 0) {
            _incomeCents = existing.monthlyIncomeCents;
            _fixedCents = existing.fixedExpensesCents;
            _variableCents = existing.variableExpensesCents;
            _debtBudgetCents = existing.debtBudgetCents;
          }

          final available = _incomeCents - _fixedCents - _variableCents;
          final surplus = available - _debtBudgetCents;

          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                CurrencyInput(
                  label: 'Monthly Income (take-home)',
                  initialValueCents: _incomeCents,
                  onChanged: (v) => setState(() => _incomeCents = v),
                ),
                const SizedBox(height: 12),
                CurrencyInput(
                  label: 'Fixed Expenses (rent, utilities…)',
                  initialValueCents: _fixedCents,
                  onChanged: (v) => setState(() => _fixedCents = v),
                ),
                const SizedBox(height: 12),
                CurrencyInput(
                  label: 'Variable Expenses (food, transport…)',
                  initialValueCents: _variableCents,
                  onChanged: (v) => setState(() => _variableCents = v),
                ),
                const SizedBox(height: 24),
                // Available display
                _SummaryRow(
                  label: 'Available for debt',
                  value: Currency.format(available.clamp(0, 999999999)),
                  color: available >= 0 ? AppColors.success : AppColors.danger,
                ),
                const SizedBox(height: 16),
                // Budget slider
                Text('Debt Payment Budget', style: theme.textTheme.bodyLarge),
                const SizedBox(height: 8),
                Slider(
                  value: _debtBudgetCents
                      .toDouble()
                      .clamp(0, available.toDouble().clamp(0, 999999999)),
                  max: available.toDouble().clamp(1, 999999999),
                  onChanged: available > 0
                      ? (v) => setState(() => _debtBudgetCents = v.round())
                      : null,
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('\$0', style: theme.textTheme.bodyMedium),
                    Text(
                      Currency.format(_debtBudgetCents),
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      Currency.format(available.clamp(0, 999999999)),
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _SummaryRow(
                  label: 'Remaining surplus',
                  value: Currency.format(surplus.clamp(0, 999999999)),
                  color: surplus >= 0 ? AppColors.textSecondary : AppColors.danger,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _isSaving ? null : _save,
                  child: _isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Save Budget'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _save() async {
    setState(() => _isSaving = true);
    try {
      final cashFlow = CashFlow(
        monthlyIncomeCents: _incomeCents,
        fixedExpensesCents: _fixedCents,
        variableExpensesCents: _variableCents,
        debtBudgetCents: _debtBudgetCents,
      );
      await ref.read(cashFlowRepositoryProvider).save(cashFlow);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Budget saved')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: theme.textTheme.bodyMedium),
        Text(
          value,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
