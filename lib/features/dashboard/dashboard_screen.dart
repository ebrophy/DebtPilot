import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/engine/optimizer.dart';
import '../../core/models/simulation_result.dart';
import '../../core/utils/currency.dart';
import '../../shared/theme/app_colors.dart';
import '../../shared/widgets/empty_state.dart';
import '../cards/providers/cards_provider.dart';
import '../cash_flow/providers/cash_flow_provider.dart';
import 'widgets/debt_summary_card.dart';
import 'widgets/interest_saved_badge.dart';
import 'widgets/next_payment_card.dart';

final _optimizerProvider = Provider<Optimizer>((ref) => Optimizer());

final _dashboardResultProvider = FutureProvider<SimulationResult?>((ref) async {
  final cards = await ref.watch(cardsStreamProvider.future);
  final cashFlow = await ref.watch(cashFlowProvider.future);
  if (cards.isEmpty || cashFlow == null) return null;

  final optimizer = ref.watch(_optimizerProvider);
  return optimizer.bestResult(
    cards: cards,
    cashFlow: cashFlow,
    startMonth: DateTime(DateTime.now().year, DateTime.now().month, 1),
  );
});

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardsAsync = ref.watch(cardsStreamProvider);
    final cashFlowAsync = ref.watch(cashFlowProvider);
    final resultAsync = ref.watch(_dashboardResultProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('DebtPilot'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.go('/settings'),
          ),
        ],
      ),
      body: cardsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (cards) {
          if (cards.isEmpty) {
            return EmptyState(
              icon: Icons.credit_card_outlined,
              title: 'Welcome to DebtPilot',
              subtitle:
                  'Add your credit cards to get a personalized payoff plan.',
              action: ElevatedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('Add First Card'),
                onPressed: () => context.push('/cards/new'),
              ),
            );
          }

          final cashFlow = cashFlowAsync.value;
          if (cashFlow == null) {
            return EmptyState(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Set Your Budget',
              subtitle: 'Enter your monthly income and expenses to generate a payoff plan.',
              action: ElevatedButton.icon(
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Set Budget'),
                onPressed: () => context.go('/cash-flow'),
              ),
            );
          }

          final totalDebt = cards.fold<int>(0, (s, c) => s + c.balanceCents);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              DebtSummaryCard(
                totalDebtCents: totalDebt,
                cardCount: cards.length,
                result: resultAsync.value,
              ),
              const SizedBox(height: 16),
              resultAsync.when(
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: CircularProgressIndicator(),
                  ),
                ),
                error: (e, _) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text('Could not generate plan: $e'),
                  ),
                ),
                data: (result) {
                  if (result == null) return const SizedBox.shrink();
                  if (!result.isFeasible) {
                    return _CrisisAlert(reason: result.infeasibilityReason ?? '');
                  }
                  return Column(
                    children: [
                      if (result.nextMonth != null)
                        NextPaymentCard(month: result.nextMonth!),
                      const SizedBox(height: 16),
                      InterestSavedBadge(result: result),
                      if (result.promoAlerts.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        _PromoAlertsCard(result: result),
                      ],
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
              // Quick actions
              Row(
                children: [
                  Expanded(
                    child: _QuickAction(
                      icon: Icons.credit_card_outlined,
                      label: 'Manage Cards',
                      onTap: () => context.go('/cards'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _QuickAction(
                      icon: Icons.calendar_month_outlined,
                      label: 'View Schedule',
                      onTap: () => context.go('/schedule'),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CrisisAlert extends StatelessWidget {
  const _CrisisAlert({required this.reason});

  final String reason;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.danger.withOpacity(0.15),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.warning_amber_rounded, color: AppColors.danger),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Budget Crisis',
                    style: TextStyle(
                      color: AppColors.danger,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(reason),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PromoAlertsCard extends StatelessWidget {
  const _PromoAlertsCard({required this.result});

  final SimulationResult result;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.warning.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.timer_outlined, color: AppColors.warning, size: 18),
                SizedBox(width: 8),
                Text(
                  'Promo Rate Alerts',
                  style: TextStyle(
                    color: AppColors.warning,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (final alert in result.promoAlerts) ...[
              Text(
                '${alert.cardName}: ${Currency.format(alert.projectedBalanceAtExpiry)} '
                'remaining at expiry → ${alert.postPromoApr.toStringAsFixed(2)}% APR',
              ),
              const SizedBox(height: 4),
            ],
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, color: AppColors.primary),
              const SizedBox(width: 8),
              Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
            ],
          ),
        ),
      ),
    );
  }
}
