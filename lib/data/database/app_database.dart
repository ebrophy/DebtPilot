import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'daos/cards_dao.dart';
import 'daos/cash_flows_dao.dart';
import 'tables/cards_table.dart';
import 'tables/cash_flows_table.dart';
import 'tables/payment_history_table.dart';
import 'tables/saved_schedules_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    CardsTable,
    CashFlowsTable,
    PaymentHistoryTable,
    SavedSchedulesTable,
  ],
  daos: [CardsDao, CashFlowsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'debt_pilot.db'));
    return NativeDatabase.createInBackground(file);
  });
}
