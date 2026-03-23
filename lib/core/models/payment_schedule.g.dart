// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardPayment _$CardPaymentFromJson(Map<String, dynamic> json) => _CardPayment(
      cardId: json['cardId'] as String,
      cardName: json['cardName'] as String,
      paymentCents: (json['paymentCents'] as num).toInt(),
      interestAccruedCents: (json['interestAccruedCents'] as num).toInt(),
      balanceAfterCents: (json['balanceAfterCents'] as num).toInt(),
      isMinimumOnly: json['isMinimumOnly'] as bool,
    );

Map<String, dynamic> _$CardPaymentToJson(_CardPayment instance) =>
    <String, dynamic>{
      'cardId': instance.cardId,
      'cardName': instance.cardName,
      'paymentCents': instance.paymentCents,
      'interestAccruedCents': instance.interestAccruedCents,
      'balanceAfterCents': instance.balanceAfterCents,
      'isMinimumOnly': instance.isMinimumOnly,
    };

_MonthlyPayment _$MonthlyPaymentFromJson(Map<String, dynamic> json) =>
    _MonthlyPayment(
      month: DateTime.parse(json['month'] as String),
      cardPayments: (json['cardPayments'] as List<dynamic>)
          .map((e) => CardPayment.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalPaidCents: (json['totalPaidCents'] as num).toInt(),
      totalInterestCents: (json['totalInterestCents'] as num).toInt(),
      totalRemainingDebtCents: (json['totalRemainingDebtCents'] as num).toInt(),
    );

Map<String, dynamic> _$MonthlyPaymentToJson(_MonthlyPayment instance) =>
    <String, dynamic>{
      'month': instance.month.toIso8601String(),
      'cardPayments': instance.cardPayments,
      'totalPaidCents': instance.totalPaidCents,
      'totalInterestCents': instance.totalInterestCents,
      'totalRemainingDebtCents': instance.totalRemainingDebtCents,
    };
