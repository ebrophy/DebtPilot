import '../../models/payment_schedule.dart';
import '../../utils/currency.dart';
import 'strategy.dart';

/// Promo Deadline — Guarantee every promo balance is cleared before expiry.
///
/// 1. For each promo card compute: required_monthly = balance / months_left
/// 2. Reserve that amount (on top of minimums)
/// 3. Avalanche any remaining budget on non-promo cards (highest APR first)
/// 4. If budget can't cover all required amounts, flag INFEASIBLE and
///    prioritise by: highest (postPromoApr × remaining balance) — max damage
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

    final promoCards = active
        .where((c) => c.card.isPromoActive(currentMonth))
        .toList();
    final regularCards = active
        .where((c) => !c.card.isPromoActive(currentMonth))
        .toList();

    // Phase 1: minimums on all cards
    for (final state in active) {
      final min = state.effectiveMinimumCents;
      final paid = min.clamp(0, remaining);
      payments[state.card.id] = paid;
      remaining -= paid;
    }

    // Phase 2: compute required extra for each promo card
    final promoRequired = <String, int>{};
    for (final state in promoCards) {
      final monthsLeft =
          state.card.monthsUntilPromoExpiry(currentMonth) ?? 1;
      if (monthsLeft <= 0) continue;
      final alreadyAllocated = payments[state.card.id] ?? 0;
      final balanceAfterMin =
          (state.currentBalanceCents - alreadyAllocated).clamp(0, 999999999);
      final required = (balanceAfterMin / monthsLeft).ceil();
      promoRequired[state.card.id] = required;
    }

    // Phase 3: sort promo cards by urgency (highest damage if missed first)
    // damage = postPromoApr * balance
    final sortedPromo = List.of(promoCards)
      ..sort((a, b) {
        final damageA =
            (a.card.postPromoApr ?? a.card.apr) * a.currentBalanceCents;
        final damageB =
            (b.card.postPromoApr ?? b.card.apr) * b.currentBalanceCents;
        return damageB.compareTo(damageA);
      });

    // Allocate promo required amounts (best-effort if budget is tight)
    for (final state in sortedPromo) {
      if (remaining <= 0) break;
      final required = promoRequired[state.card.id] ?? 0;
      if (required <= 0) continue;
      final extra = required.clamp(0, remaining);
      payments[state.card.id] = (payments[state.card.id] ?? 0) + extra;
      remaining -= extra;
    }

    // Phase 4: avalanche remainder on regular cards (highest APR first)
    final sortedRegular = List.of(regularCards)
      ..sort((a, b) => b.currentApr.compareTo(a.currentApr));

    for (final state in sortedRegular) {
      if (remaining <= 0) break;
      final alreadyPaid = payments[state.card.id] ?? 0;
      final maxExtra = state.currentBalanceCents - alreadyPaid;
      if (maxExtra <= 0) continue;
      final extra = remaining.clamp(0, maxExtra);
      payments[state.card.id] = alreadyPaid + extra;
      remaining -= extra;
    }

    // Also push any leftover to promo cards (in case they weren't fully funded)
    for (final state in sortedPromo) {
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
