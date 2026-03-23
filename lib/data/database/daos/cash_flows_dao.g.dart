// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_flows_dao.dart';

// ignore_for_file: type=lint
mixin _$CashFlowsDaoMixin on DatabaseAccessor<AppDatabase> {
  $CashFlowsTableTable get cashFlowsTable => attachedDatabase.cashFlowsTable;
  CashFlowsDaoManager get managers => CashFlowsDaoManager(this);
}

class CashFlowsDaoManager {
  final _$CashFlowsDaoMixin _db;
  CashFlowsDaoManager(this._db);
  $$CashFlowsTableTableTableManager get cashFlowsTable =>
      $$CashFlowsTableTableTableManager(
          _db.attachedDatabase, _db.cashFlowsTable);
}
