import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_account.freezed.dart';
part 'card_account.g.dart';

@freezed
class CardAccount with _$CardAccount {
  const factory CardAccount({
    required String id,
    required String name,
    String? lastFourDigits,
    required int balanceCents,
    required double apr,
    required int minimumPaymentCents,
    required int creditLimitCents,
    // Promo rate fields — null means no promo
    double? promoApr,
    DateTime? promoExpiresAt,
    double? postPromoApr,
    // Metadata
    required int statementCloseDay,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CardAccount;

  factory CardAccount.fromJson(Map<String, dynamic> json) =>
      _$CardAccountFromJson(json);
}

extension CardAccountX on CardAccount {
  /// Whether this card currently has an active promotional rate.
  bool get hasPromo => promoApr != null && promoExpiresAt != null;

  /// Whether the promo is still active as of [asOf].
  bool isPromoActive(DateTime asOf) =>
      hasPromo && asOf.isBefore(promoExpiresAt!);

  /// Effective APR as of [asOf].
  double effectiveApr(DateTime asOf) {
    if (isPromoActive(asOf)) return promoApr!;
    return apr;
  }

  /// Months remaining until promo expiry from [asOf], or null if no promo.
  int? monthsUntilPromoExpiry(DateTime asOf) {
    if (!hasPromo) return null;
    final diff = promoExpiresAt!.difference(asOf);
    return (diff.inDays / 30.44).ceil().clamp(0, 9999);
  }

  /// Utilization ratio (0.0–1.0).
  double get utilizationRatio =>
      creditLimitCents > 0 ? balanceCents / creditLimitCents : 0.0;
}
