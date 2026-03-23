import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/cash_flow.dart';
import '../../../data/repositories/cash_flow_repository.dart';
import '../../cards/providers/cards_provider.dart';

final cashFlowRepositoryProvider = Provider<CashFlowRepository>((ref) {
  return CashFlowRepository(ref.watch(appDatabaseProvider));
});

final cashFlowProvider = StreamProvider<CashFlow?>((ref) {
  return ref.watch(cashFlowRepositoryProvider).watchActive();
});
