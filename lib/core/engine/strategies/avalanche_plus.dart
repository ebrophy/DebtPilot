import '../../models/card_account.dart';
import '../../models/payment_schedule.dart';
import '../../models/promo_transaction.dart';
import '../../utils/currency.dart';
import 'strategy.dart';

/// Avalanche+ — Minimize total interest with promo-rate awareness.
///
/// For each dollar above minimums, compute the *marginal cost of deferral*:
/// - Regular card / non-promo balance: monthly_rate = apr / 12
/// - Promo card: cost = post_promo_apr / 12 * (12 / months_left)
///   weighted by the soonest-expiring active tranche.
///
/// A card with multiple promo tranches uses the most urgent active tranche to
/// compute the marginal cost (since the next payment dollar clears that tranche
/// first before reaching later-expiring or non-promo portions).
class AvalanchePlusStrategy extends PayoffStrategy {
  const AvalanchePlusStrategy();

  @override
  String get name => 'Avalanche+';

  @override
  String get description =>
      'Minimizes total interest paid. Promo-aware: treats '
      'expiring 0% cards as high-priority to avoid rate jumps.';

  @override
  List<CardPayment> allocate(
    List<CardState> cards,
    int availableCents,
    DateTime currentMonth,
  ) {
    final active = cards.where((c) => !c.isPaidOff).toList();
    final payments = <String, int>{};

    // Phase 1: allocate minimums.
    var remaining = availableCents;
    for (final state in active) {
      final min = state.effectiveMinimumCents;
      final paid = min.clamp(0, remaining);
      payments[state.card.id] = paid;
      remaining -= paid;
    }

    // Phase 2: sort by marginal deferral cost (descending) and fill surplus.
    final sorted = List.of(active)
      ..sort((a, b) {
        final costA = _marginalCost(a, currentMonth);
        final costB = _marginalCost(b, currentMonth);
        return costB.compareTo(costA);
      });

    for (final state in sorted) {
      if (remaining <= 0) break;
      final alreadyPaid = payments[state.card.id] ?? 0;
      final maxExtra = state.currentBalanceCents - alreadyPaid;
      if (maxExtra <= 0) continue;
      final extra = remaining.clamp(0, maxExtra);
      payments[state.card.id] = alreadyPaid + extra;
      remaining -= extra;
    }

    return _buildPayments(cards, payments);
  }

  /// Marginal cost of deferring $1 for one month on [state].
  ///
  /// Uses the most urgent active promo tranche if present, otherwise the
  /// card's standard APR.
  double _marginalCost(CardState state, DateTime currentMonth) {
    final urgentTranche = state.mostUrgentActiveTranche(currentMonth);

    if (urgentTranche != null) {
      final monthsLeft = urgentTranche.monthsUntilExpiry(currentMonth);
      if (monthsLeft <= 0) {
        // Promo already over — paying this tranche at post-promo rate.
        return urgentTranche.postPromoApr / 100 / 12;
      }
      // Cost = the rate we'll be paying after expiry, weighted by urgency.
      return urgentTranche.postPromoApr / 100 / 12 * (12 / monthsLeft);
    }

    // No active promo: plain monthly interest rate on the standard balance.
    return state.currentApr / 100 / 12;
  }

  List<CardPayment> _buildPayments(
    List<CardState> cards,
    Map<String, int> payments,
  ) {
    return cards.map((state) {
      final paid = payments[state.card.id] ?? 0;
      final minCents = state.effectiveMinimumCents;
      return CardPayment(
        cardId: state.card.id,
        cardName: state.card.name,
        paymentCents: paid,
        interestAccruedCents: 0, // filled in by SimulationEngine
        balanceAfterCents: Currency.subtract(state.currentBalanceCents, paid),
        isMinimumOnly: paid <= minCents,
      );
    }).toList();
  }
}
