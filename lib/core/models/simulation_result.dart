import 'package:freezed_annotation/freezed_annotation.dart';

import 'payment_schedule.dart';

part 'simulation_result.freezed.dart';
part 'simulation_result.g.dart';

/// Warning generated when a promo deadline cannot be met.
@freezed
abstract class PromoAlert with _$PromoAlert {
  const factory PromoAlert({
    required String cardId,
    required String cardName,
    required DateTime promoExpiresAt,
    required int projectedBalanceAtExpiry,
    required double postPromoApr,
    /// Estimated additional interest if promo is missed.
    required int estimatedAdditionalInterestCents,
  }) = _PromoAlert;

  factory PromoAlert.fromJson(Map<String, dynamic> json) =>
      _$PromoAlertFromJson(json);
}

/// Full output for one strategy run.
@freezed
abstract class SimulationResult with _$SimulationResult {
  const factory SimulationResult({
    required String strategyName,
    required String strategyDescription,
    required List<MonthlyPayment> schedule,
    required int totalInterestPaidCents,
    required int totalPaidCents,
    required int monthsToDebtFree,
    required bool allPromosCleared,
    required List<PromoAlert> promoAlerts,
    required bool isFeasible,
    String? infeasibilityReason,
  }) = _SimulationResult;

  factory SimulationResult.fromJson(Map<String, dynamic> json) =>
      _$SimulationResultFromJson(json);
}

extension SimulationResultX on SimulationResult {
  /// Convenience: next month's payments (first entry in schedule).
  MonthlyPayment? get nextMonth =>
      schedule.isNotEmpty ? schedule.first : null;
}
