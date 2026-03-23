// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardAccount _$CardAccountFromJson(Map<String, dynamic> json) => _CardAccount(
      id: json['id'] as String,
      name: json['name'] as String,
      lastFourDigits: json['lastFourDigits'] as String?,
      balanceCents: (json['balanceCents'] as num).toInt(),
      apr: (json['apr'] as num).toDouble(),
      minimumPaymentCents: (json['minimumPaymentCents'] as num).toInt(),
      creditLimitCents: (json['creditLimitCents'] as num).toInt(),
      promoTransactions: (json['promoTransactions'] as List<dynamic>?)
              ?.map((e) => PromoTransaction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      statementCloseDay: (json['statementCloseDay'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$CardAccountToJson(_CardAccount instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'lastFourDigits': instance.lastFourDigits,
      'balanceCents': instance.balanceCents,
      'apr': instance.apr,
      'minimumPaymentCents': instance.minimumPaymentCents,
      'creditLimitCents': instance.creditLimitCents,
      'promoTransactions': instance.promoTransactions,
      'statementCloseDay': instance.statementCloseDay,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
