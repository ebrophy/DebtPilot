import '../models/card_account.dart';
import '../models/cash_flow.dart';
import '../models/payment_schedule.dart';
import '../models/simulation_result.dart';
import '../utils/interest_calc.dart';
import '../utils/currency.dart';
import 'strategies/strategy.dart';

/// Month-by-month debt payoff simulation engine.
///
/// For each month:
/// 1. Check promo expirations — flip APR when promo expires
/// 2. Let the strategy allocate payments
/// 3. Apply payments to balances
/// 4. Accrue interest on remaining balances (interest applied AFTER payments)
/// 5. Record state and advance to next month
class SimulationEngine {
  static const int _maxMonths = 600; // 50 years — safety circuit-breaker

  /// Run a complete simulation and return the [SimulationResult].
  SimulationResult run({
    required List<CardAccount> cards,
    required CashFlow cashFlow,
    required PayoffStrategy strategy,
    required DateTime startMonth,
  }) {
    // Check feasibility
    final totalMinimums = cards.fold<int>(
      0,
      (sum, c) => sum + c.minimumPaymentCents,
    );
    if (totalMinimums > cashFlow.debtBudgetCents) {
      return _buildCrisisResult(
        strategy: strategy,
        cards: cards,
        totalMinimums: totalMinimums,
        budget: cashFlow.debtBudgetCents,
      );
    }

    // Initialise mutable card states
    final states = cards.map((c) => CardState(
          card: c,
          currentBalanceCents: c.balanceCents,
          currentApr: c.effectiveApr(startMonth),
        )).toList();

    final schedule = <MonthlyPayment>[];
    var totalInterest = 0;
    var totalPaid = 0;
    var currentMonth = startMonth;
    final promoAlerts = <PromoAlert>[];

    for (var month = 0; month < _maxMonths; month++) {
      // All cards paid off?
      if (states.every((s) => s.isPaidOff)) break;

      // Step 1: update effective APRs (promo expirations)
      for (final state in states) {
        state.currentApr = state.card.effectiveApr(currentMonth);
      }

      // Step 2: allocate payments via strategy
      final rawPayments = strategy.allocate(
        states,
        cashFlow.debtBudgetCents,
        currentMonth,
      );

      // Step 3: apply payments & accrue interest
      final cardPayments = <CardPayment>[];
      var monthTotalPaid = 0;
      var monthTotalInterest = 0;

      for (final rawPayment in rawPayments) {
        final state = states.firstWhere((s) => s.card.id == rawPayment.cardId);

        if (state.isPaidOff) {
          cardPayments.add(rawPayment.copyWith(
            paymentCents: 0,
            interestAccruedCents: 0,
            balanceAfterCents: 0,
          ));
          continue;
        }

        // Apply payment
        final paid = rawPayment.paymentCents
            .clamp(0, state.currentBalanceCents);
        state.currentBalanceCents =
            Currency.subtract(state.currentBalanceCents, paid);

        // Accrue interest on remaining balance (AFTER payment)
        final interest =
            InterestCalc.monthlyInterestCents(
              state.currentBalanceCents,
              state.currentApr,
            );
        state.currentBalanceCents += interest;
        monthTotalInterest += interest;
        monthTotalPaid += paid;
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

      // Advance month
      currentMonth = _nextMonth(currentMonth);
    }

    // Build promo alerts for any promo that wasn't cleared before expiry
    for (final state in states) {
      final card = state.card;
      if (!card.hasPromo) continue;
      // Find the month entry when promo expired
      final expiryMonth = _monthOf(card.promoExpiresAt!);
      final monthEntry = schedule.firstWhere(
        (m) => _monthOf(m.month) == expiryMonth,
        orElse: () => schedule.last,
      );
      final cardEntry = monthEntry.cardPayments
          .firstWhere((cp) => cp.cardId == card.id,
              orElse: () => monthEntry.cardPayments.first);
      if (cardEntry.balanceAfterCents > 0) {
        final estimatedExtra = InterestCalc.projectedInterestCents(
          cardEntry.balanceAfterCents,
          card.postPromoApr ?? card.apr,
          12,
        );
        promoAlerts.add(PromoAlert(
          cardId: card.id,
          cardName: card.name,
          promoExpiresAt: card.promoExpiresAt!,
          projectedBalanceAtExpiry: cardEntry.balanceAfterCents,
          postPromoApr: card.postPromoApr ?? card.apr,
          estimatedAdditionalInterestCents: estimatedExtra,
        ));
      }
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

  DateTime _nextMonth(DateTime d) =>
      DateTime(d.year, d.month + 1, 1);

  DateTime _monthOf(DateTime d) => DateTime(d.year, d.month, 1);
}
