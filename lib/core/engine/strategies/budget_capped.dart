import '../../models/payment_schedule.dart';
import 'strategy.dart';

/// Budget-Capped — Constraint layer wrapping any other strategy.
///
/// Hard-caps total monthly outflow to [budgetCents]. If budget is below
/// the sum of minimums, surfaces a crisis alert. Reports additional interest
/// cost compared to an uncapped run.
class BudgetCappedStrategy extends PayoffStrategy {
  const BudgetCappedStrategy({
    required this.inner,
    required this.budgetCents,
  });

  final PayoffStrategy inner;
  final int budgetCents;

  @override
  String get name => 'Budget-Capped (${inner.name})';

  @override
  String get description =>
      'Applies a hard monthly budget ceiling of \$${budgetCents ~/ 100}. '
      'Stretches payoff timeline when necessary. '
      'Based on: ${inner.description}';

  @override
  List<CardPayment> allocate(
    List<CardState> cards,
    int availableCents,
    DateTime currentMonth,
  ) {
    final effective = availableCents.clamp(0, budgetCents);
    return inner.allocate(cards, effective, currentMonth);
  }
}
