import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_schedule.freezed.dart';
part 'payment_schedule.g.dart';

/// A single card's payment for one month.
@freezed
abstract class CardPayment with _$CardPayment {
  const factory CardPayment({
    required String cardId,
    required String cardName,
    required int paymentCents,
    required int interestAccruedCents,
    required int balanceAfterCents,
    required bool isMinimumOnly,
  }) = _CardPayment;

  factory CardPayment.fromJson(Map<String, dynamic> json) =>
      _$CardPaymentFromJson(json);
}

/// All card payments for a single month.
@freezed
abstract class MonthlyPayment with _$MonthlyPayment {
  const factory MonthlyPayment({
    required DateTime month,
    required List<CardPayment> cardPayments,
    required int totalPaidCents,
    required int totalInterestCents,
    required int totalRemainingDebtCents,
  }) = _MonthlyPayment;

  factory MonthlyPayment.fromJson(Map<String, dynamic> json) =>
      _$MonthlyPaymentFromJson(json);
}
