import 'package:drift/drift.dart';

import '../../core/models/cash_flow.dart';
import '../database/app_database.dart';
import '../database/tables/cash_flows_table.dart';

class CashFlowRepository {
  CashFlowRepository(this._db);

  final AppDatabase _db;

  Stream<CashFlow?> watchActive() =>
      _db.cashFlowsDao.watchActiveCashFlow().map(
        (row) => row == null ? null : _rowToModel(row),
      );

  Future<CashFlow?> getActive() async {
    final row = await _db.cashFlowsDao.getActiveCashFlow();
    return row == null ? null : _rowToModel(row);
  }

  Future<CashFlow> save(CashFlow cashFlow) async {
    final now = DateTime.now();
    await _db.cashFlowsDao.upsertCashFlow(CashFlowsTableCompanion(
      monthlyIncomeCents: Value(cashFlow.monthlyIncomeCents),
      fixedExpensesCents: Value(cashFlow.fixedExpensesCents),
      variableExpensesCents: Value(cashFlow.variableExpensesCents),
      debtBudgetCents: Value(cashFlow.debtBudgetCents),
      createdAt: Value(now),
      updatedAt: Value(now),
    ));
    return cashFlow;
  }

  CashFlow _rowToModel(CashFlowsTableData row) => CashFlow(
        monthlyIncomeCents: row.monthlyIncomeCents,
        fixedExpensesCents: row.fixedExpensesCents,
        variableExpensesCents: row.variableExpensesCents,
        debtBudgetCents: row.debtBudgetCents,
      );
}
