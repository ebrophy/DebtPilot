import '../models/card_account.dart';
import '../models/cash_flow.dart';
import '../models/payment_schedule.dart';
import '../models/simulation_result.dart';
import '../utils/interest_calc.dart';
import 'strategies/strategy.dart';

/// Month-by-month debt payoff simulation engine.
///
/// For each month:
/// 1. Fire promo-expiry alerts for tranches that expire this month.
/// 2. Update each [CardState]'s effective APR.
/// 3. Let the strategy allocate total payments per card.
/// 4. Apply payments (engine distributes across promo tranches automatically).
/// 5. Accrue interest per-tranche and on non-promo balance.
/// 6. Record state and advance to next month.
class SimulationEngine {
  static const int _maxMonths = 600; // 50 years — safety circuit-breaker

  SimulationResult run({
    required List<CardAccount> cards,
    required CashFlow cashFlow,
    required PayoffStrategy strategy,
    required DateTime startMonth,
  }) {
    // Feasibility check
    final totalMinimums =
        cards.fold<int>(0, (sum, c) => sum + c.minimumPaymentCents);
    if (totalMinimums > cashFlow.debtBudgetCents) {
      return _buildCrisisResult(
        strategy: strategy,
        cards: cards,
        totalMinimums: totalMinimums,
        budget: cashFlow.debtBudgetCents,
      );
    }

    // Initialise mutable card states with per-tranche balance maps.
    final states = cards.map((c) {
      final trancheBalances = {
        for (final t in c.promoTransactions) t.id: t.balanceCents,
      };
      return CardState(
        card: c,
        currentBalanceCents: c.balanceCents,
        currentApr: c.apr,
        trancheBalances: trancheBalances,
      );
    }).toList();

    final schedule = <MonthlyPayment>[];
    var totalInterest = 0;
    var totalPaid = 0;
    var currentMonth = startMonth;
    final promoAlerts = <PromoAlert>[];

    for (var month = 0; month < _maxMonths; month++) {
      if (states.every((s) => s.isPaidOff)) break;

      // Step 1: check for promo expirations this month and record alerts.
      for (final state in states) {
        for (final t in state.card.promoTransactions) {
          if (_isSameMonth(currentMonth, t.expiresAt)) {
            final bal = state.trancheBalances[t.id] ?? 0;
            if (bal > 0) {
              promoAlerts.add(PromoAlert(
                cardId: state.card.id,
                cardName: state.card.name,
                promoExpiresAt: t.expiresAt,
                projectedBalanceAtExpiry: bal,
                postPromoApr: t.postPromoApr,
                estimatedAdditionalInterestCents:
                    InterestCalc.projectedInterestCents(
                        bal, t.postPromoApr, 12),
              ));
            }
          }
        }
      }

      // Step 2: update non-promo APR (in case it changes — currently constant,
      //         but kept here for future variable-rate support).
      for (final state in states) {
        state.currentApr = state.card.apr;
      }

      // Step 3: strategy allocates total payment per card.
      final rawPayments = strategy.allocate(
        states,
        cashFlow.debtBudgetCents,
        currentMonth,
      );

      // Step 4 & 5: apply payments and accrue interest.
      final cardPayments = <CardPayment>[];
      var monthTotalPaid = 0;
      var monthTotalInterest = 0;

      for (final rawPayment in rawPayments) {
        final state =
            states.firstWhere((s) => s.card.id == rawPayment.cardId);

        if (state.isPaidOff) {
          cardPayments.add(rawPayment.copyWith(
            paymentCents: 0,
            interestAccruedCents: 0,
            balanceAfterCents: 0,
          ));
          continue;
        }

        // Apply payment — distributes across tranches internally.
        final paid = state.applyPayment(rawPayment.paymentCents, currentMonth);

        // Accrue interest on all segments.
        final interest = state.accrueInterest(currentMonth);

        monthTotalPaid += paid;
        monthTotalInterest += interest;
        totalInterest += interest;
        totalPaid += paid;

        cardPayments.add(rawPayment.copyWith(
          paymentCents: paid,
          interestAccruedCents: interest,
          balanceAfterCents: state.currentBalanceCents,
          isMinimumOnly: paid <= state.effectiveMinimumCents,
        ));
      }

      final totalRemainingDebt =
          states.fold<int>(0, (sum, s) => sum + s.currentBalanceCents);

      schedule.add(MonthlyPayment(
        month: currentMonth,
        cardPayments: cardPayments,
        totalPaidCents: monthTotalPaid,
        totalInterestCents: monthTotalInterest,
        totalRemainingDebtCents: totalRemainingDebt,
      ));

      currentMonth = _nextMonth(currentMonth);
    }

    return SimulationResult(
      strategyName: strategy.name,
      strategyDescription: strategy.description,
      schedule: schedule,
      totalInterestPaidCents: totalInterest,
      totalPaidCents: totalPaid,
      monthsToDebtFree: schedule.length,
      allPromosCleared: promoAlerts.isEmpty,
      promoAlerts: promoAlerts,
      isFeasible: true,
    );
  }

  SimulationResult _buildCrisisResult({
    required PayoffStrategy strategy,
    required List<CardAccount> cards,
    required int totalMinimums,
    required int budget,
  }) {
    return SimulationResult(
      strategyName: strategy.name,
      strategyDescription: strategy.description,
      schedule: const [],
      totalInterestPaidCents: 0,
      totalPaidCents: 0,
      monthsToDebtFree: 0,
      allPromosCleared: false,
      promoAlerts: const [],
      isFeasible: false,
      infeasibilityReason:
          'Budget (\$${budget ~/ 100}) is less than the sum of minimum '
          'payments (\$${totalMinimums ~/ 100}). Increase your debt budget or '
          'reduce expenses to proceed.',
    );
  }

  DateTime _nextMonth(DateTime d) => DateTime(d.year, d.month + 1, 1);

  bool _isSameMonth(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month;
}
