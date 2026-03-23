import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/card_account.dart';
import '../../../data/database/app_database.dart';
import '../../../data/repositories/card_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final cardsRepositoryProvider = Provider<CardRepository>((ref) {
  return CardRepository(ref.watch(appDatabaseProvider));
});

final cardsStreamProvider = StreamProvider<List<CardAccount>>((ref) {
  return ref.watch(cardsRepositoryProvider).watchAll();
});

final cardByIdProvider =
    FutureProvider.family<CardAccount?, String>((ref, id) {
  return ref.watch(cardsRepositoryProvider).getById(id);
});
