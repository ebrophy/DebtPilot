import 'package:freezed_annotation/freezed_annotation.dart';

part 'cash_flow.freezed.dart';
part 'cash_flow.g.dart';

@freezed
abstract class CashFlow with _$CashFlow {
  const factory CashFlow({
    required int monthlyIncomeCents,
    required int fixedExpensesCents,
    required int variableExpensesCents,
    required int debtBudgetCents,
  }) = _CashFlow;

  factory CashFlow.fromJson(Map<String, dynamic> json) =>
      _$CashFlowFromJson(json);
}

extension CashFlowX on CashFlow {
  /// Total monthly available after expenses.
  int get availableCents =>
      monthlyIncomeCents - fixedExpensesCents - variableExpensesCents;

  /// Validates that the debt budget does not exceed available funds.
  bool get isDebtBudgetValid => debtBudgetCents <= availableCents;

  /// Surplus remaining after debt payments.
  int get surplusCents => availableCents - debtBudgetCents;
}
