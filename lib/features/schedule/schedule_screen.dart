import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/engine/optimizer.dart';
import '../../core/models/simulation_result.dart';
import '../../core/utils/currency.dart';
import '../../shared/theme/app_colors.dart';
import '../../shared/widgets/empty_state.dart';
import '../cards/providers/cards_provider.dart';
import '../cash_flow/providers/cash_flow_provider.dart';

final _allResultsProvider =
    FutureProvider<List<SimulationResult>>((ref) async {
  final cards = await ref.watch(cardsStreamProvider.future);
  final cashFlow = await ref.watch(cashFlowProvider.future);
  if (cards.isEmpty || cashFlow == null) return [];

  final optimizer = Optimizer();
  return optimizer.runAll(
    cards: cards,
    cashFlow: cashFlow,
    startMonth: DateTime(DateTime.now().year, DateTime.now().month, 1),
  );
});

class ScheduleScreen extends ConsumerStatefulWidget {
  const ScheduleScreen({super.key});

  @override
  ConsumerState<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends ConsumerState<ScheduleScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resultsAsync = ref.watch(_allResultsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payoff Schedule'),
      ),
      body: resultsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (results) {
          if (results.isEmpty) {
            return const EmptyState(
              icon: Icons.calendar_month_outlined,
              title: 'No schedule yet',
              subtitle:
                  'Add cards and set your budget to generate a payoff plan.',
            );
          }

          _tabController?.dispose();
          _tabController = TabController(length: results.length, vsync: this);
          final tabController = _tabController!;

          return Column(
            children: [
              _StrategyComparisonHeader(results: results),
              TabBar(
                controller: tabController,
                isScrollable: true,
                tabs: results
                    .map((r) => Tab(text: r.strategyName))
                    .toList(),
              ),
              Expanded(
                child: TabBarView(
                  controller: tabController,
                  children: results
                      .map((r) => _ScheduleTab(result: r))
                      .toList(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StrategyComparisonHeader extends StatelessWidget {
  const _StrategyComparisonHeader({required this.results});

  final List<SimulationResult> results;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final best = results.first;
    final worst = results.last;
    final saving = worst.totalInterestPaidCents - best.totalInterestPaidCents;

    return Container(
      padding: const EdgeInsets.all(16),
      color: AppColors.surfaceVariant,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Best Strategy: ${best.strategyName}',
              style: theme.textTheme.headlineMedium?.copyWith(fontSize: 16)),
          const SizedBox(height: 4),
          if (saving > 0)
            Text(
              'Saves ${Currency.format(saving)} vs. worst option',
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: AppColors.success),
            ),
        ],
      ),
    );
  }
}

class _ScheduleTab extends StatelessWidget {
  const _ScheduleTab({required this.result});

  final SimulationResult result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (!result.isFeasible) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.warning_amber, color: AppColors.danger, size: 48),
              const SizedBox(height: 16),
              Text('Infeasible', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(
                result.infeasibilityReason ?? '',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: result.schedule.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return _SummaryRow(result: result);
        }
        final month = result.schedule[index - 1];
        return _MonthRow(month: month);
      },
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.result});

  final SimulationResult result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _SummaryItem(
                label: 'Total Interest',
                value: Currency.format(result.totalInterestPaidCents),
                color: AppColors.danger,
              ),
              _SummaryItem(
                label: 'Total Paid',
                value: Currency.format(result.totalPaidCents),
              ),
              _SummaryItem(
                label: 'Months',
                value: '${result.monthsToDebtFree}',
                color: AppColors.success,
              ),
            ],
          ),
          if (!result.allPromosCleared) ...[
            const SizedBox(height: 8),
            const Row(
              children: [
                Icon(Icons.warning_amber, color: AppColors.warning, size: 16),
                SizedBox(width: 4),
                Text(
                  'Some promo deadlines will be missed',
                  style: TextStyle(color: AppColors.warning, fontSize: 13),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({required this.label, required this.value, this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11)),
          Text(
            value,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthRow extends StatelessWidget {
  const _MonthRow({required this.month});

  final dynamic month;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                _formatMonth(month.month as DateTime),
                style: theme.textTheme.bodyLarge
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              const Spacer(),
              Text(
                'Paid: ${Currency.format(month.totalPaidCents as int)}',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: 6),
          for (final cp in (month.cardPayments as List)
              .where((cp) => (cp.paymentCents as int) > 0)) ...[
            Row(
              children: [
                Text(cp.cardName as String,
                    style: theme.textTheme.bodyMedium),
                const Spacer(),
                Text(
                  Currency.format(cp.paymentCents as int),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '→ ${Currency.format(cp.balanceAfterCents as int)}',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                ),
              ],
            ),
          ],
          if ((month.totalInterestCents as int) > 0)
            Text(
              'Interest: ${Currency.format(month.totalInterestCents as int)}',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.danger,
                fontSize: 12,
              ),
            ),
        ],
      ),
    );
  }

  String _formatMonth(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[d.month - 1]} ${d.year}';
  }
}
