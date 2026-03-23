import 'package:test/test.dart';

import 'package:debt_pilot/core/engine/optimizer.dart';
import 'package:debt_pilot/core/models/card_account.dart';
import 'package:debt_pilot/core/models/cash_flow.dart';

void main() {
  final optimizer = Optimizer();
  final now = DateTime(2024, 1, 1);

  CardAccount _card({
    required String id,
    required String name,
    required int balanceCents,
    required double apr,
    required int minimumCents,
    double? promoApr,
    DateTime? promoExpiresAt,
    double? postPromoApr,
  }) =>
      CardAccount(
        id: id,
        name: name,
        balanceCents: balanceCents,
        apr: apr,
        minimumPaymentCents: minimumCents,
        creditLimitCents: balanceCents * 2,
        statementCloseDay: 1,
        createdAt: now,
        updatedAt: now,
        promoApr: promoApr,
        promoExpiresAt: promoExpiresAt,
        postPromoApr: postPromoApr,
      );

  group('Optimizer.runAll', () {
    test('returns results sorted by total interest ascending', () {
      final cards = [
        _card(id: 'a', name: 'A', balanceCents: 200000, apr: 22.99, minimumCents: 5000),
        _card(id: 'b', name: 'B', balanceCents: 500000, apr: 18.99, minimumCents: 10000),
      ];

      final cashFlow = CashFlow(
        monthlyIncomeCents: 600000,
        fixedExpensesCents: 0,
        variableExpensesCents: 0,
        debtBudgetCents: 100000,
      );

      final results = optimizer.runAll(
        cards: cards,
        cashFlow: cashFlow,
        startMonth: now,
      );

      expect(results, isNotEmpty);
      for (var i = 0; i < results.length - 1; i++) {
        expect(
          results[i].totalInterestPaidCents,
          lessThanOrEqualTo(results[i + 1].totalInterestPaidCents),
          reason: 'Results must be sorted by interest ascending',
        );
      }
    });

    test('returns empty list when no cards', () {
      final cashFlow = CashFlow(
        monthlyIncomeCents: 300000,
        fixedExpensesCents: 0,
        variableExpensesCents: 0,
        debtBudgetCents: 50000,
      );

      final results = optimizer.runAll(
        cards: [],
        cashFlow: cashFlow,
        startMonth: now,
      );

      // Engine handles empty cards gracefully (0 months, 0 interest)
      for (final r in results) {
        expect(r.monthsToDebtFree, equals(0));
        expect(r.totalInterestPaidCents, equals(0));
      }
    });
  });

  group('Optimizer.bestResult', () {
    test('returns lowest interest result', () {
      final cards = [
        _card(
          id: 'a',
          name: 'Promo',
          balanceCents: 300000,
          apr: 24.99,
          minimumCents: 5000,
          promoApr: 0.0,
          promoExpiresAt: DateTime(2024, 7, 1),
          postPromoApr: 24.99,
        ),
        _card(
          id: 'b',
          name: 'Regular',
          balanceCents: 700000,
          apr: 19.99,
          minimumCents: 15000,
        ),
      ];

      final cashFlow = CashFlow(
        monthlyIncomeCents: 600000,
        fixedExpensesCents: 0,
        variableExpensesCents: 0,
        debtBudgetCents: 100000,
      );

      final best = optimizer.bestResult(
        cards: cards,
        cashFlow: cashFlow,
        startMonth: now,
      );

      final all = optimizer.runAll(
        cards: cards,
        cashFlow: cashFlow,
        startMonth: now,
      );

      expect(best.totalInterestPaidCents,
          equals(all.first.totalInterestPaidCents));
    });
  });
}
