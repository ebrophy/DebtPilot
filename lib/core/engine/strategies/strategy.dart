import '../../models/card_account.dart';
import '../../models/promo_transaction.dart';
import '../../models/payment_schedule.dart';
import '../../utils/interest_calc.dart';

/// Mutable state for one card during a simulation run.
///
/// [currentBalanceCents] is the **total** balance (promo + non-promo).
/// [trancheBalances] tracks each [PromoTransaction]'s remaining balance
/// independently so interest and priority can be computed per-segment.
class CardState {
  CardState({
    required this.card,
    required this.currentBalanceCents,
    required this.currentApr,
    required Map<String, int> trancheBalances,
  }) : trancheBalances = Map.of(trancheBalances);

  final CardAccount card;

  /// Total balance across all segments.
  int currentBalanceCents;

  /// Standard (non-promo) APR — used for the non-promo portion of the balance.
  double currentApr;

  /// Per-tranche remaining balances, keyed by [PromoTransaction.id].
  Map<String, int> trancheBalances;

  bool get isPaidOff => currentBalanceCents <= 0;

  int get effectiveMinimumCents =>
      isPaidOff ? 0 : card.minimumPaymentCents.clamp(0, currentBalanceCents);

  /// Balance not covered by any promo segment.
  int get nonPromoBalanceCents {
    final promoSum =
        trancheBalances.values.fold<int>(0, (s, v) => s + v);
    return (currentBalanceCents - promoSum).clamp(0, currentBalanceCents);
  }

  /// Apply [paymentCents] to this card.
  ///
  /// Distribution order:
  /// 1. Active promo tranches, soonest-expiring first (clear before deadline).
  /// 2. Expired promo tranches (they're now accruing post-promo interest).
  /// 3. Non-promo balance (implicit — covered by reducing [currentBalanceCents]).
  ///
  /// Returns the actual amount paid (capped at [currentBalanceCents]).
  int applyPayment(int paymentCents, DateTime asOf) {
    final paid = paymentCents.clamp(0, currentBalanceCents);
    var remaining = paid;

    // Sort tranches: active (soonest first), then expired.
    final tranches = card.promoTransactions
        .where((t) => (trancheBalances[t.id] ?? 0) > 0)
        .toList()
      ..sort((a, b) {
        final aActive = a.isActive(asOf);
        final bActive = b.isActive(asOf);
        if (aActive && !bActive) return -1;
        if (!aActive && bActive) return 1;
        return a.expiresAt.compareTo(b.expiresAt);
      });

    for (final t in tranches) {
      if (remaining <= 0) break;
      final cur = trancheBalances[t.id] ?? 0;
      final toApply = remaining.clamp(0, cur);
      trancheBalances[t.id] = cur - toApply;
      remaining -= toApply;
    }

    currentBalanceCents -= paid;
    return paid;
  }

  /// Accrue one month's interest on every balance segment and return the total.
  ///
  /// Each promo tranche uses its own current APR (0% while active, post-promo
  /// after expiry). The non-promo portion uses [currentApr].
  int accrueInterest(DateTime asOf) {
    var totalInterest = 0;

    for (final t in card.promoTransactions) {
      final balance = trancheBalances[t.id] ?? 0;
      if (balance <= 0) continue;
      final rate = t.currentApr(asOf);
      final interest = InterestCalc.monthlyInterestCents(balance, rate);
      trancheBalances[t.id] = balance + interest;
      totalInterest += interest;
    }

    final nonPromo = nonPromoBalanceCents;
    if (nonPromo > 0) {
      totalInterest +=
          InterestCalc.monthlyInterestCents(nonPromo, currentApr);
    }

    currentBalanceCents += totalInterest;
    return totalInterest;
  }

  /// The most urgent active promo tranche (soonest expiry with balance > 0),
  /// or null if there are none.
  PromoTransaction? mostUrgentActiveTranche(DateTime asOf) {
    final active = card.promoTransactions
        .where((t) => t.isActive(asOf) && (trancheBalances[t.id] ?? 0) > 0)
        .toList();
    if (active.isEmpty) return null;
    active.sort((a, b) => a.expiresAt.compareTo(b.expiresAt));
    return active.first;
  }
}

/// Abstract interface all payoff strategies must implement.
abstract class PayoffStrategy {
  const PayoffStrategy();

  String get name;
  String get description;

  /// Allocate [availableCents] across [cards] for one month.
  ///
  /// Returns a [CardPayment] for every card (even paid-off ones, with 0).
  /// The sum of all payments must not exceed [availableCents].
  /// Minimum payments must always be honoured if funds allow.
  List<CardPayment> allocate(
    List<CardState> cards,
    int availableCents,
    DateTime currentMonth,
  );
}
