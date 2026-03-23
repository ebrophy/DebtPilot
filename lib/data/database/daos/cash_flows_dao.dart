import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/cash_flows_table.dart';

part 'cash_flows_dao.g.dart';

@DriftAccessor(tables: [CashFlowsTable])
class CashFlowsDao extends DatabaseAccessor<AppDatabase>
    with _$CashFlowsDaoMixin {
  CashFlowsDao(super.db);

  /// The active cash flow (most recently updated).
  Future<CashFlowsTableData?> getActiveCashFlow() =>
      (select(cashFlowsTable)
            ..orderBy([
              (t) =>
                  OrderingTerm(expression: t.updatedAt, mode: OrderingMode.desc),
            ])
            ..limit(1))
          .getSingleOrNull();

  /// Watch the active cash flow reactively.
  Stream<CashFlowsTableData?> watchActiveCashFlow() =>
      (select(cashFlowsTable)
            ..orderBy([
              (t) =>
                  OrderingTerm(expression: t.updatedAt, mode: OrderingMode.desc),
            ])
            ..limit(1))
          .watchSingleOrNull();

  /// Upsert the cash flow (only one row is ever kept active).
  Future<int> upsertCashFlow(CashFlowsTableCompanion cashFlow) =>
      into(cashFlowsTable).insertOnConflictUpdate(cashFlow);
}
