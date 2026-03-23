import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../core/models/card_account.dart';
import '../database/app_database.dart';
import '../database/tables/cards_table.dart';

class CardRepository {
  CardRepository(this._db);

  final AppDatabase _db;
  final _uuid = const Uuid();

  Stream<List<CardAccount>> watchAll() =>
      _db.cardsDao.watchAllCards().map(
        (rows) => rows.map(_rowToModel).toList(),
      );

  Future<List<CardAccount>> getAll() async {
    final rows = await _db.cardsDao.getAllCards();
    return rows.map(_rowToModel).toList();
  }

  Future<CardAccount?> getById(String id) async {
    final row = await _db.cardsDao.getCard(id);
    return row == null ? null : _rowToModel(row);
  }

  Future<CardAccount> create({
    required String name,
    String? lastFourDigits,
    required int balanceCents,
    required double apr,
    required int minimumPaymentCents,
    required int creditLimitCents,
    double? promoApr,
    DateTime? promoExpiresAt,
    double? postPromoApr,
    required int statementCloseDay,
  }) async {
    final now = DateTime.now();
    final id = _uuid.v4();
    await _db.cardsDao.upsertCard(CardsTableCompanion(
      id: Value(id),
      name: Value(name),
      lastFourDigits: Value(lastFourDigits),
      balanceCents: Value(balanceCents),
      apr: Value(apr),
      minimumPaymentCents: Value(minimumPaymentCents),
      creditLimitCents: Value(creditLimitCents),
      promoApr: Value(promoApr),
      promoExpiresAt: Value(promoExpiresAt),
      postPromoApr: Value(postPromoApr),
      statementCloseDay: Value(statementCloseDay),
      createdAt: Value(now),
      updatedAt: Value(now),
    ));
    return (await getById(id))!;
  }

  Future<CardAccount> update(CardAccount card) async {
    final now = DateTime.now();
    await _db.cardsDao.upsertCard(CardsTableCompanion(
      id: Value(card.id),
      name: Value(card.name),
      lastFourDigits: Value(card.lastFourDigits),
      balanceCents: Value(card.balanceCents),
      apr: Value(card.apr),
      minimumPaymentCents: Value(card.minimumPaymentCents),
      creditLimitCents: Value(card.creditLimitCents),
      promoApr: Value(card.promoApr),
      promoExpiresAt: Value(card.promoExpiresAt),
      postPromoApr: Value(card.postPromoApr),
      statementCloseDay: Value(card.statementCloseDay),
      createdAt: Value(card.createdAt),
      updatedAt: Value(now),
    ));
    return card.copyWith(updatedAt: now);
  }

  Future<void> delete(String id) => _db.cardsDao.deleteCard(id);

  CardAccount _rowToModel(CardsTableData row) => CardAccount(
        id: row.id,
        name: row.name,
        lastFourDigits: row.lastFourDigits,
        balanceCents: row.balanceCents,
        apr: row.apr,
        minimumPaymentCents: row.minimumPaymentCents,
        creditLimitCents: row.creditLimitCents,
        promoApr: row.promoApr,
        promoExpiresAt: row.promoExpiresAt,
        postPromoApr: row.postPromoApr,
        statementCloseDay: row.statementCloseDay,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
      );
}
