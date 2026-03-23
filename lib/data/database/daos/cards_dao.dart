import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/cards_table.dart';

part 'cards_dao.g.dart';

@DriftAccessor(tables: [CardsTable])
class CardsDao extends DatabaseAccessor<AppDatabase> with _$CardsDaoMixin {
  CardsDao(super.db);

  /// All cards, ordered by creation date.
  Future<List<CardsTableData>> getAllCards() =>
      (select(cardsTable)..orderBy([(t) => OrderingTerm(expression: t.createdAt)])).get();

  /// Watch all cards reactively.
  Stream<List<CardsTableData>> watchAllCards() =>
      (select(cardsTable)..orderBy([(t) => OrderingTerm(expression: t.createdAt)])).watch();

  /// Single card by id.
  Future<CardsTableData?> getCard(String id) =>
      (select(cardsTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Insert or replace a card.
  Future<void> upsertCard(CardsTableCompanion card) =>
      into(cardsTable).insertOnConflictUpdate(card);

  /// Delete a card by id.
  Future<int> deleteCard(String id) =>
      (delete(cardsTable)..where((t) => t.id.equals(id))).go();
}
