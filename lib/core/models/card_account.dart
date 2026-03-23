import 'package:freezed_annotation/freezed_annotation.dart';

import 'promo_transaction.dart';

part 'card_account.freezed.dart';
part 'card_account.g.dart';

@freezed
abstract class CardAccount with _$CardAccount {
  const factory CardAccount({
    required String id,
    required String name,
    String? lastFourDigits,
    required int balanceCents,
    required double apr,
    required int minimumPaymentCents,
    required int creditLimitCents,

    /// Zero or more promotional-rate balance segments.
    /// Each segment has its own balance, rate, and expiry date.
    /// The sum of segment balances must not exceed [balanceCents].
    @Default([]) List<PromoTransaction> promoTransactions,

    // Metadata
    required int statementCloseDay,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CardAccount;

  factory CardAccount.fromJson(Map<String, dynamic> json) =>
      _$CardAccountFromJson(json);
}

extension CardAccountX on CardAccount {
  /// Whether this card has any promotional-rate segments.
  bool get hasPromo => promoTransactions.isNotEmpty;

  /// Whether any promo segment is still active as of [asOf].
  bool isPromoActive(DateTime asOf) =>
      promoTransactions.any((t) => t.isActive(asOf) && t.balanceCents > 0);

  /// Weighted-average effective APR across all balance segments as of [asOf].
  /// Used for display and coarse sorting; the engine uses per-tranche rates.
  double effectiveApr(DateTime asOf) {
    if (balanceCents <= 0) return apr;
    final promoTotal =
        promoTransactions.fold<int>(0, (s, t) => s + t.balanceCents);
    final nonPromoBalance = (balanceCents - promoTotal).clamp(0, balanceCents);

    var weightedSum = apr * nonPromoBalance.toDouble();
    for (final t in promoTransactions) {
      weightedSum += t.currentApr(asOf) * t.balanceCents;
    }
    return weightedSum / balanceCents;
  }

  /// Months until the soonest active promo expires from [asOf], or null.
  int? monthsUntilPromoExpiry(DateTime asOf) {
    final active = promoTransactions
        .where((t) => t.isActive(asOf) && t.balanceCents > 0)
        .toList();
    if (active.isEmpty) return null;
    active.sort((a, b) => a.expiresAt.compareTo(b.expiresAt));
    return active.first.monthsUntilExpiry(asOf);
  }

  /// Utilization ratio (0.0–1.0).
  double get utilizationRatio =>
      creditLimitCents > 0 ? balanceCents / creditLimitCents : 0.0;
}
