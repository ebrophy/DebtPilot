// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_flow.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CashFlow _$CashFlowFromJson(Map<String, dynamic> json) => _CashFlow(
      monthlyIncomeCents: (json['monthlyIncomeCents'] as num).toInt(),
      fixedExpensesCents: (json['fixedExpensesCents'] as num).toInt(),
      variableExpensesCents: (json['variableExpensesCents'] as num).toInt(),
      debtBudgetCents: (json['debtBudgetCents'] as num).toInt(),
    );

Map<String, dynamic> _$CashFlowToJson(_CashFlow instance) => <String, dynamic>{
      'monthlyIncomeCents': instance.monthlyIncomeCents,
      'fixedExpensesCents': instance.fixedExpensesCents,
      'variableExpensesCents': instance.variableExpensesCents,
      'debtBudgetCents': instance.debtBudgetCents,
    };
