import '../models/card_account.dart';
import '../models/cash_flow.dart';
import '../models/simulation_result.dart';
import 'simulation_engine.dart';
import 'strategies/avalanche_plus.dart';
import 'strategies/budget_capped.dart';
import 'strategies/fastest_payoff.dart';
import 'strategies/promo_deadline.dart';
import 'strategies/strategy.dart';

/// Comparison summary between two strategy results.
class StrategyComparison {
  const StrategyComparison({
    required this.baseline,
    required this.alternative,
  });

  final SimulationResult baseline;
  final SimulationResult alternative;

  int get interestDifferenceCents =>
      alternative.totalInterestPaidCents - baseline.totalInterestPaidCents;

  int get monthsDifference =>
      alternative.monthsToDebtFree - baseline.monthsToDebtFree;

  String get summary {
    final interestDiff = interestDifferenceCents.abs();
    final monthsDiff = monthsDifference.abs();
    final name = alternative.strategyName;
    final baseName = baseline.strategyName;

    if (interestDifferenceCents > 0) {
      return '$name costs \$${interestDiff ~/ 100} more in interest '
          'but is $monthsDiff month(s) ${monthsDiff < 0 ? 'faster' : 'longer'} '
          'than $baseName.';
    } else if (interestDifferenceCents < 0) {
      return '$name saves \$${interestDiff ~/ 100} in interest '
          'vs $baseName.';
    }
    return '$name and $baseName have identical total interest.';
  }
}

/// Runs all strategies, compares results, and surfaces tradeoffs.
class Optimizer {
  Optimizer({SimulationEngine? engine})
      : _engine = engine ?? SimulationEngine();

  final SimulationEngine _engine;

  static const _strategies = <PayoffStrategy>[
    AvalanchePlusStrategy(),
    PromoDeadlineStrategy(),
    FastestPayoffStrategy(),
  ];

  /// Run all strategies and return results sorted by total interest (ascending).
  List<SimulationResult> runAll({
    required List<CardAccount> cards,
    required CashFlow cashFlow,
    required DateTime startMonth,
  }) {
    final results = _strategies
        .map(
          (s) => _engine.run(
            cards: cards,
            cashFlow: cashFlow,
            strategy: s,
            startMonth: startMonth,
          ),
        )
        .toList();

    // Also run budget-capped variants if debtBudgetCents < available
    if (cashFlow.debtBudgetCents < cashFlow.availableCents) {
      for (final s in _strategies) {
        final capped = BudgetCappedStrategy(
          inner: s,
          budgetCents: cashFlow.debtBudgetCents,
        );
        results.add(_engine.run(
          cards: cards,
          cashFlow: cashFlow,
          strategy: capped,
          startMonth: startMonth,
        ));
      }
    }

    results.sort(
      (a, b) => a.totalInterestPaidCents.compareTo(b.totalInterestPaidCents),
    );

    return results;
  }

  /// Best result (lowest total interest).
  SimulationResult bestResult({
    required List<CardAccount> cards,
    required CashFlow cashFlow,
    required DateTime startMonth,
  }) {
    return runAll(cards: cards, cashFlow: cashFlow, startMonth: startMonth)
        .first;
  }

  /// Generate comparisons relative to [baseline] (first result by default).
  List<StrategyComparison> comparisons({
    required List<CardAccount> cards,
    required CashFlow cashFlow,
    required DateTime startMonth,
  }) {
    final results =
        runAll(cards: cards, cashFlow: cashFlow, startMonth: startMonth);
    if (results.isEmpty) return [];
    final baseline = results.first;
    return results
        .skip(1)
        .map((r) => StrategyComparison(baseline: baseline, alternative: r))
        .toList();
  }
}
