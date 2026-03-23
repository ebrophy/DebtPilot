import 'package:freezed_annotation/freezed_annotation.dart';

part 'promo_transaction.freezed.dart';
part 'promo_transaction.g.dart';

/// A single promotional-rate balance segment on a card.
///
/// Cards like PayPal Credit allow multiple simultaneous 0% promos, each with
/// its own balance and expiration date. [PromoTransaction] models one such
/// segment so the engine can track and prioritize each deadline independently.
@freezed
abstract class PromoTransaction with _$PromoTransaction {
  const factory PromoTransaction({
    required String id,

    /// Portion of the card balance subject to this promo.
    required int balanceCents,

    /// Promotional APR — typically 0.0 for interest-free offers.
    @Default(0.0) double promoApr,

    /// The cliff date: after this the [postPromoApr] kicks in.
    required DateTime expiresAt,

    /// Rate that applies once the promo window closes.
    required double postPromoApr,

    /// Optional human-readable label, e.g. "MacBook", "Holiday shopping".
    String? label,
  }) = _PromoTransaction;

  factory PromoTransaction.fromJson(Map<String, dynamic> json) =>
      _$PromoTransactionFromJson(json);
}

extension PromoTransactionX on PromoTransaction {
  bool isActive(DateTime asOf) => asOf.isBefore(expiresAt);

  double currentApr(DateTime asOf) =>
      isActive(asOf) ? promoApr : postPromoApr;

  /// Months until this promo expires from [asOf]. Returns 0 if already expired.
  int monthsUntilExpiry(DateTime asOf) {
    final diff = expiresAt.difference(asOf);
    return (diff.inDays / 30.44).ceil().clamp(0, 9999);
  }
}
