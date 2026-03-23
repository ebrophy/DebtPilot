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
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            // v1 → v2: replaced the three single-promo columns with a JSON
            // array column. Drop and recreate the cards table.
            // (Safe in dev — no production data yet.)
            await m.drop(cardsTable);
            await m.create(cardsTable);
          }
        },
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'debt_pilot.db'));
    return NativeDatabase.createInBackground(file);
  });
}
