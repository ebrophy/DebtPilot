import 'package:drift/drift.dart';

class SavedSchedulesTable extends Table {
  @override
  String get tableName => 'saved_schedules';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get strategyName => text()();
  TextColumn get scheduleJson => text()(); // JSON blob of SimulationResult
  DateTimeColumn get savedAt => dateTime()();
}
