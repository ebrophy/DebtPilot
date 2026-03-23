import 'package:drift/drift.dart';

class CardsTable extends Table {
  @override
  String get tableName => 'cards';

  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get lastFourDigits => text().nullable()();
  IntColumn get balanceCents => integer()();
  RealColumn get apr => real()();
  IntColumn get minimumPaymentCents => integer()();
  IntColumn get creditLimitCents => integer()();
  RealColumn get promoApr => real().nullable()();
  DateTimeColumn get promoExpiresAt => dateTime().nullable()();
  RealColumn get postPromoApr => real().nullable()();
  IntColumn get statementCloseDay => integer()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
