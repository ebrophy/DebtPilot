import '../../models/card_account.dart';
import '../../models/promo_transaction.dart';
import '../../models/payment_schedule.dart';
import '../../utils/currency.dart';
import 'strategy.dart';

/// Promo Deadline — Guarantee every promo balance is cleared before expiry.
///
/// Works on individual (card, tranche) pairs rather than whole cards, so a
/// card like PayPal Credit with several stacked 0% promotions has each segment
/// treated as an independent deadline.
///
/// Algorithm:
/// 1. Allocate minimums on all cards.
/// 2. For every active promo tranche, compute:
///      required_extra = tranche_balance / months_left − already_allocated
/// 3. Sort tranches by urgency (highest post-promo damage: APR × balance).
/// 4. Fund each tranche's required extra in priority order.
/// 5. Avalanche any remaining budget on regular (non-promo) cards.
/// 6. Push leftover to under-funded promo tranches.
class PromoDeadlineStrategy extends PayoffStrategy {
  const PromoDeadlineStrategy();

  @override
  String get name => 'Promo Deadline';

  @override
  String get description =>
      'Guarantees every promotional rate balance is paid off before expiry. '
      'Prevents expensive rate jumps. May cost slightly more in total interest.';

  @override
  List<CardPayment> allocate(
    List<CardState> cards,
    int availableCents,
    DateTime currentMonth,
  ) {
    final active = cards.where((c) => !c.isPaidOff).toList();
    final payments = <String, int>{};
    var remaining = availableCents;

    // Phase 1: minimums on all cards.
    for (final state in active) {
      final min = state.effectiveMinimumCents;
      final paid = min.clamp(0, remaining);
      payments[state.card.id] = paid;
      remaining -= paid;
    }

    // Collect all active promo (card, tranche) pairs.
    final promoPairs = <_PromoPair>[];
    for (final state in active) {
      for (final t in state.card.promoTransactions) {
        if (!t.isActive(currentMonth)) continue;
        final bal = state.trancheBalances[t.id] ?? 0;
        if (bal <= 0) continue;
        promoPairs.add(_PromoPair(state: state, tranche: t, balanceCents: bal));
      }
    }

    // Phase 2: compute required extra per tranche.
    final required = <_PromoPair, int>{};
    for (final pair in promoPairs) {
      final monthsLeft = pair.tranche.monthsUntilExpiry(currentMonth);
      if (monthsLeft <= 0) continue;
      final alreadyAllocated = payments[pair.state.card.id] ?? 0;
      // Pro-rate the already-allocated minimum against this tranche's share
      // of the card balance to avoid over-counting.
      final trancheFraction = pair.state.currentBalanceCents > 0
          ? pair.balanceCents / pair.state.currentBalanceCents
          : 0.0;
      final minContribution =
          (alreadyAllocated * trancheFraction).round();
      final balanceAfterMin =
          (pair.balanceCents - minContribution).clamp(0, pair.balanceCents);
      final req = (balanceAfterMin / monthsLeft).ceil();
      required[pair] = req;
    }

    // Phase 3: sort by urgency (highest damage = post-promo APR × balance).
    promoPairs.sort((a, b) {
      final damageA = a.tranche.postPromoApr * a.balanceCents;
      final damageB = b.tranche.postPromoApr * b.balanceCents;
      return damageB.compareTo(damageA);
    });

    // Phase 4: fund required extras (best-effort if budget is tight).
    for (final pair in promoPairs) {
      if (remaining <= 0) break;
      final req = required[pair] ?? 0;
      if (req <= 0) continue;
      final extra = req.clamp(0, remaining);
      payments[pair.state.card.id] =
          (payments[pair.state.card.id] ?? 0) + extra;
      remaining -= extra;
    }

    // Phase 5: avalanche remainder on non-promo cards.
    final regularCards = active
        .where((c) => !c.card.isPromoActive(currentMonth))
        .toList()
      ..sort((a, b) => b.currentApr.compareTo(a.currentApr));

    for (final state in regularCards) {
      if (remaining <= 0) break;
      final alreadyPaid = payments[state.card.id] ?? 0;
      final maxExtra = state.currentBalanceCents - alreadyPaid;
      if (maxExtra <= 0) continue;
      final extra = remaining.clamp(0, maxExtra);
      payments[state.card.id] = alreadyPaid + extra;
      remaining -= extra;
    }

    // Phase 6: push any leftover to promo cards that weren't fully funded.
    final promoCards = active
        .where((c) => c.card.isPromoActive(currentMonth))
        .toList();
    for (final state in promoCards) {
      if (remaining <= 0) break;
      final alreadyPaid = payments[state.card.id] ?? 0;
      final maxExtra = state.currentBalanceCents - alreadyPaid;
      if (maxExtra <= 0) continue;
      final extra = remaining.clamp(0, maxExtra);
      payments[state.card.id] = alreadyPaid + extra;
      remaining -= extra;
    }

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

class _PromoPair {
  const _PromoPair({
    required this.state,
    required this.tranche,
    required this.balanceCents,
  });
  final CardState state;
  final PromoTransaction tranche;
  final int balanceCents;
}
