import '../../models/payment_schedule.dart';
import '../../utils/currency.dart';
import 'strategy.dart';

/// Fastest Payoff — Minimize months to debt-free.
///
/// Hybrid strategy: mostly avalanche by effective APR, but with a bias toward
/// smaller balances when they can be eliminated within 1–2 months. Freed
/// minimum payments are recycled (snowball acceleration effect).
class FastestPayoffStrategy extends PayoffStrategy {
  const FastestPayoffStrategy();

  @override
  String get name => 'Fastest Payoff';

  @override
  String get description =>
      'Minimizes months to become debt-free. Hybrid of avalanche and snowball: '
      'eliminates small balances quickly to accelerate freed minimum payments.';

  @override
  List<CardPayment> allocate(
    List<CardState> cards,
    int availableCents,
    DateTime currentMonth,
  ) {
    final active = cards.where((c) => !c.isPaidOff).toList();
    final payments = <String, int>{};
    var remaining = availableCents;

    // Phase 1: minimums
    for (final state in active) {
      final min = state.effectiveMinimumCents;
      final paid = min.clamp(0, remaining);
      payments[state.card.id] = paid;
      remaining -= paid;
    }

    if (remaining <= 0 || active.isEmpty) {
      return _buildPayments(cards, payments);
    }

    // Phase 2: find cards that can be eliminated within 2 months
    // (balance after min ≤ 2× remaining surplus). Prioritise these.
    final quickWins = active.where((s) {
      final balanceAfterMin =
          (s.currentBalanceCents - (payments[s.card.id] ?? 0)).clamp(0, 999999999);
      return balanceAfterMin <= remaining * 2;
    }).toList()
      // Among quick-wins, prefer smallest balance first (classic snowball)
      ..sort((a, b) {
        final balA =
            a.currentBalanceCents - (payments[a.card.id] ?? 0);
        final balB =
            b.currentBalanceCents - (payments[b.card.id] ?? 0);
        return balA.compareTo(balB);
      });

    for (final state in quickWins) {
      if (remaining <= 0) break;
      final alreadyPaid = payments[state.card.id] ?? 0;
      final maxExtra = state.currentBalanceCents - alreadyPaid;
      if (maxExtra <= 0) continue;
      final extra = remaining.clamp(0, maxExtra);
      payments[state.card.id] = alreadyPaid + extra;
      remaining -= extra;
    }

    // Phase 3: avalanche by effective APR for remainder
    final sortedByApr = List.of(active)
      ..sort((a, b) => b.currentApr.compareTo(a.currentApr));

    for (final state in sortedByApr) {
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
        interestAccruedCents: 0,
        balanceAfterCents: Currency.subtract(state.currentBalanceCents, paid),
        isMinimumOnly: paid <= minCents,
      );
    }).toList();
  }
}
