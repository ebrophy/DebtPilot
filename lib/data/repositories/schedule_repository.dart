import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/models/simulation_result.dart';
import '../database/app_database.dart';
import '../database/tables/saved_schedules_table.dart';

class ScheduleRepository {
  ScheduleRepository(this._db);

  final AppDatabase _db;

  Future<void> saveSchedule(SimulationResult result) async {
    await (_db.into(_db.savedSchedulesTable).insert(
          SavedSchedulesTableCompanion(
            strategyName: Value(result.strategyName),
            scheduleJson: Value(jsonEncode(result.toJson())),
            savedAt: Value(DateTime.now()),
          ),
        ));
  }

  Future<List<SimulationResult>> getSavedSchedules() async {
    final rows = await _db.select(_db.savedSchedulesTable).get();
    return rows
        .map((r) =>
            SimulationResult.fromJson(
              jsonDecode(r.scheduleJson) as Map<String, dynamic>,
            ))
        .toList();
  }
}
