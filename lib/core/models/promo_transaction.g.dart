// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promo_transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PromoTransaction _$PromoTransactionFromJson(Map<String, dynamic> json) =>
    _PromoTransaction(
      id: json['id'] as String,
      balanceCents: (json['balanceCents'] as num).toInt(),
      promoApr: (json['promoApr'] as num?)?.toDouble() ?? 0.0,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      postPromoApr: (json['postPromoApr'] as num).toDouble(),
      label: json['label'] as String?,
    );

Map<String, dynamic> _$PromoTransactionToJson(_PromoTransaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'balanceCents': instance.balanceCents,
      'promoApr': instance.promoApr,
      'expiresAt': instance.expiresAt.toIso8601String(),
      'postPromoApr': instance.postPromoApr,
      'label': instance.label,
    };
