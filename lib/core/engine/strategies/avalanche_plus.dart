import '../../models/card_account.dart';
import '../../models/payment_schedule.dart';
import '../../utils/currency.dart';
import 'strategy.dart';

/// Avalanche+ — Minimize total interest with promo-rate awareness.
///
/// For each dollar above minimums, compute the *marginal cost of deferral*:
/// - Regular card:  monthly_rate = apr / 12
/// - Promo card:    post_promo_apr / 12 * months_of_exposure_if_not_paid
///
/// This naturally prioritizes a 0% card that's about to jump to 26.99% with
/// only 3 months left over a stable 22% card.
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

    // Phase 1: allocate minimums
    var remaining = availableCents;
    for (final state in active) {
      final min = state.effectiveMinimumCents;
      final paid = min.clamp(0, remaining);
      payments[state.card.id] = paid;
      remaining -= paid;
    }

    // Phase 2: sort by marginal deferral cost (descending) and distribute surplus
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
  double _marginalCost(CardState state, DateTime currentMonth) {
    final card = state.card;
    if (!card.isPromoActive(currentMonth)) {
      // Regular card: simple monthly rate
      return state.currentApr / 100 / 12;
    }

    // Promo card: cost is the expected rate after promo expires, weighted by
    // the exposure window. The sooner the promo expires, the higher the cost.
    final monthsLeft = card.monthsUntilPromoExpiry(currentMonth) ?? 0;
    if (monthsLeft <= 0) {
      // Promo already expired — treat as post-promo rate
      return (card.postPromoApr ?? card.apr) / 100 / 12;
    }
    final postRate = (card.postPromoApr ?? card.apr) / 100 / 12;
    // Exposure = every month after the promo expires this dollar will accrue
    // postRate interest. Over an infinite horizon the cost converges, but we
    // weight by how soon that exposure begins.
    return postRate * (12 / monthsLeft);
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
