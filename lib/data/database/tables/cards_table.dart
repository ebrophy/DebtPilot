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

  /// JSON-encoded list of [PromoTransaction] objects.
  /// Empty array '[]' means no promo segments.
  TextColumn get promoTransactionsJson =>
      text().withDefault(const Constant('[]'))();

  IntColumn get statementCloseDay => integer()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
