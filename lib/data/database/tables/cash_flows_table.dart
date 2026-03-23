import 'package:drift/drift.dart';

class CashFlowsTable extends Table {
  @override
  String get tableName => 'cash_flows';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get monthlyIncomeCents => integer()();
  IntColumn get fixedExpensesCents => integer()();
  IntColumn get variableExpensesCents => integer()();
  IntColumn get debtBudgetCents => integer()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}
