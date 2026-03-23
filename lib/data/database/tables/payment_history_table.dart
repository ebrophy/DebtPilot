import 'package:drift/drift.dart';

class PaymentHistoryTable extends Table {
  @override
  String get tableName => 'payment_history';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get cardId => text()();
  DateTimeColumn get paymentMonth => dateTime()();
  IntColumn get paymentCents => integer()();
  IntColumn get interestCents => integer()();
  IntColumn get balanceAfterCents => integer()();
  DateTimeColumn get recordedAt => dateTime()();
}
