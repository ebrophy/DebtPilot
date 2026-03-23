import '../../models/card_account.dart';
import '../../models/payment_schedule.dart';

/// Snapshot of a card's state at a given point during simulation.
class CardState {
  CardState({
    required this.card,
    required this.currentBalanceCents,
    required this.currentApr,
  });

  final CardAccount card;
  int currentBalanceCents;
  double currentApr;

  bool get isPaidOff => currentBalanceCents <= 0;

  int get effectiveMinimumCents =>
      isPaidOff ? 0 : card.minimumPaymentCents.clamp(0, currentBalanceCents);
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
