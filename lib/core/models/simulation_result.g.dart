// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'simulation_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PromoAlert _$PromoAlertFromJson(Map<String, dynamic> json) => _PromoAlert(
      cardId: json['cardId'] as String,
      cardName: json['cardName'] as String,
      promoExpiresAt: DateTime.parse(json['promoExpiresAt'] as String),
      projectedBalanceAtExpiry:
          (json['projectedBalanceAtExpiry'] as num).toInt(),
      postPromoApr: (json['postPromoApr'] as num).toDouble(),
      estimatedAdditionalInterestCents:
          (json['estimatedAdditionalInterestCents'] as num).toInt(),
    );

Map<String, dynamic> _$PromoAlertToJson(_PromoAlert instance) =>
    <String, dynamic>{
      'cardId': instance.cardId,
      'cardName': instance.cardName,
      'promoExpiresAt': instance.promoExpiresAt.toIso8601String(),
      'projectedBalanceAtExpiry': instance.projectedBalanceAtExpiry,
      'postPromoApr': instance.postPromoApr,
      'estimatedAdditionalInterestCents':
          instance.estimatedAdditionalInterestCents,
    };

_SimulationResult _$SimulationResultFromJson(Map<String, dynamic> json) =>
    _SimulationResult(
      strategyName: json['strategyName'] as String,
      strategyDescription: json['strategyDescription'] as String,
      schedule: (json['schedule'] as List<dynamic>)
          .map((e) => MonthlyPayment.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalInterestPaidCents: (json['totalInterestPaidCents'] as num).toInt(),
      totalPaidCents: (json['totalPaidCents'] as num).toInt(),
      monthsToDebtFree: (json['monthsToDebtFree'] as num).toInt(),
      allPromosCleared: json['allPromosCleared'] as bool,
      promoAlerts: (json['promoAlerts'] as List<dynamic>)
          .map((e) => PromoAlert.fromJson(e as Map<String, dynamic>))
          .toList(),
      isFeasible: json['isFeasible'] as bool,
      infeasibilityReason: json['infeasibilityReason'] as String?,
    );

Map<String, dynamic> _$SimulationResultToJson(_SimulationResult instance) =>
    <String, dynamic>{
      'strategyName': instance.strategyName,
      'strategyDescription': instance.strategyDescription,
      'schedule': instance.schedule,
      'totalInterestPaidCents': instance.totalInterestPaidCents,
      'totalPaidCents': instance.totalPaidCents,
      'monthsToDebtFree': instance.monthsToDebtFree,
      'allPromosCleared': instance.allPromosCleared,
      'promoAlerts': instance.promoAlerts,
      'isFeasible': instance.isFeasible,
      'infeasibilityReason': instance.infeasibilityReason,
    };
