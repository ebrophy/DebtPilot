import 'package:test/test.dart';

import 'package:debt_pilot/core/engine/simulation_engine.dart';
import 'package:debt_pilot/core/engine/strategies/avalanche_plus.dart';
import 'package:debt_pilot/core/engine/strategies/promo_deadline.dart';
import 'package:debt_pilot/core/models/card_account.dart';
import 'package:debt_pilot/core/models/cash_flow.dart';

void main() {
  final engine = SimulationEngine();
  final now = DateTime(2024, 1, 1);

  CardAccount _card({
    required String id,
    required String name,
    required int balanceCents,
    required double apr,
    required int minimumCents,
    int creditLimitCents = 1000000,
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
        creditLimitCents: creditLimitCents,
        statementCloseDay: 1,
        createdAt: now,
        updatedAt: now,
        promoApr: promoApr,
        promoExpiresAt: promoExpiresAt,
        postPromoApr: postPromoApr,
      );

  group('Fixture 1: Simple promo payoff', () {
    // Card A: $3,000 balance, 0% APR, expires in 6 months, post-promo 24.99%
    // Budget: $600/mo
    // Expected: pay ~$500/mo on Card A, done in 6 months, ~$0 interest

    final cards = [
      _card(
        id: 'a',
        name: 'Card A',
        balanceCents: 300000, // $3,000
        apr: 24.99,
        minimumCents: 2500, // $25 min
        promoApr: 0.0,
        promoExpiresAt: DateTime(2024, 7, 1), // 6 months away
        postPromoApr: 24.99,
      ),
    ];

    final cashFlow = CashFlow(
      monthlyIncomeCents: 500000,
      fixedExpensesCents: 200000,
      variableExpensesCents: 100000,
      debtBudgetCents: 60000, // $600/mo
    );

    test('PromoDeadline: pays off promo card before expiry', () {
      final result = engine.run(
        cards: cards,
        cashFlow: cashFlow,
        strategy: const PromoDeadlineStrategy(),
        startMonth: now,
      );

      expect(result.isFeasible, isTrue);
      expect(result.monthsToDebtFree, lessThanOrEqualTo(7),
          reason: 'Should pay off within 6-7 months');
      expect(result.totalInterestPaidCents, equals(0),
          reason: 'No interest at 0% APR');
      expect(result.allPromosCleared, isTrue,
          reason: 'Promo should be cleared before expiry');
    });

    test('AvalanchePlus: also clears promo early due to promo-awareness', () {
      final result = engine.run(
        cards: cards,
        cashFlow: cashFlow,
        strategy: const AvalanchePlusStrategy(),
        startMonth: now,
      );

      expect(result.isFeasible, isTrue);
      expect(result.totalInterestPaidCents, equals(0),
          reason: 'Should finish within promo window: no interest');
      expect(result.monthsToDebtFree, lessThanOrEqualTo(6));
    });
  });

  group('Fixture 2: Promo vs high-interest tradeoff', () {
    // Card A: $2,000 at 0% APR, expires in 4 months, post-promo 26.99%
    // Card B: $5,000 at 22.99% APR
    // Budget: $800/mo

    final cards = [
      _card(
        id: 'a',
        name: 'Card A (Promo)',
        balanceCents: 200000, // $2,000
        apr: 26.99,
        minimumCents: 2500,
        promoApr: 0.0,
        promoExpiresAt: DateTime(2024, 5, 1), // 4 months away
        postPromoApr: 26.99,
      ),
      _card(
        id: 'b',
        name: 'Card B (High APR)',
        balanceCents: 500000, // $5,000
        apr: 22.99,
        minimumCents: 10000,
      ),
    ];

    final cashFlow = CashFlow(
      monthlyIncomeCents: 600000,
      fixedExpensesCents: 0,
      variableExpensesCents: 0,
      debtBudgetCents: 80000, // $800/mo
    );

    test('PromoDeadline: clears Card A before expiry', () {
      final result = engine.run(
        cards: cards,
        cashFlow: cashFlow,
        strategy: const PromoDeadlineStrategy(),
        startMonth: now,
      );

      expect(result.isFeasible, isTrue);
      expect(result.allPromosCleared, isTrue,
          reason: 'Promo Deadline must clear Card A before month 5');

      // In month 4, Card A should be paid off
      final month4 = result.schedule[3];
      final cardAPayment = month4.cardPayments
          .firstWhere((cp) => cp.cardId == 'a');
      expect(cardAPayment.balanceAfterCents, equals(0),
          reason: 'Card A should be fully paid by month 4');
    });

    test('AvalanchePlus: splits budget intelligently', () {
      final result = engine.run(
        cards: cards,
        cashFlow: cashFlow,
        strategy: const AvalanchePlusStrategy(),
        startMonth: now,
      );

      expect(result.isFeasible, isTrue);

      // First month should put meaningful payment on Card A
      final month1 = result.schedule.first;
      final cardAPayment =
          month1.cardPayments.firstWhere((cp) => cp.cardId == 'a');
      final cardBPayment =
          month1.cardPayments.firstWhere((cp) => cp.cardId == 'b');

      // Card A (0% expiring soon) should get significant allocation
      expect(cardAPayment.paymentCents, greaterThan(cardBPayment.paymentCents),
          reason: 'Promo card should get priority due to high post-promo rate');
    });

    test('Both strategies are feasible and debt-free within reasonable time', () {
      for (final strategy in [
        const AvalanchePlusStrategy(),
        const PromoDeadlineStrategy(),
      ]) {
        final result = engine.run(
          cards: cards,
          cashFlow: cashFlow,
          strategy: strategy,
          startMonth: now,
        );
        expect(result.isFeasible, isTrue, reason: '${strategy.name} must be feasible');
        expect(result.monthsToDebtFree, lessThan(24),
            reason: '\$7K debt at \$800/mo should clear in under 2 years');
      }
    });
  });

  group('Fixture 3: Budget crisis', () {
    // Card A: $10,000 at 19.99%, min $200
    // Card B: $8,000 at 24.99%, min $160
    // Card C: $3,000 at 0%, expires in 3 months, min $75
    // Budget: $500/mo (only $65 above minimums)

    final cards = [
      _card(
        id: 'a',
        name: 'Card A',
        balanceCents: 1000000,
        apr: 19.99,
        minimumCents: 20000, // $200
      ),
      _card(
        id: 'b',
        name: 'Card B',
        balanceCents: 800000,
        apr: 24.99,
        minimumCents: 16000, // $160
      ),
      _card(
        id: 'c',
        name: 'Card C (Promo)',
        balanceCents: 300000, // $3,000
        apr: 19.99,
        minimumCents: 7500, // $75
        promoApr: 0.0,
        promoExpiresAt: DateTime(2024, 4, 1), // 3 months away
        postPromoApr: 19.99,
      ),
    ];

    final cashFlow = CashFlow(
      monthlyIncomeCents: 800000,
      fixedExpensesCents: 0,
      variableExpensesCents: 0,
      debtBudgetCents: 50000, // $500/mo — only $65 above minimums
    );

    test('Budget is tight but feasible (minimums sum = $435)', () {
      // minimums sum = $200 + $160 + $75 = $435; budget = $500; $65 surplus
      final totalMins = cards.fold<int>(0, (s, c) => s + c.minimumPaymentCents);
      expect(totalMins, equals(43500)); // $435 total
      expect(cashFlow.debtBudgetCents, greaterThan(totalMins));
    });

    test('PromoDeadline: flags promo as missed (infeasible to fully clear in 3 mo)', () {
      final result = engine.run(
        cards: cards,
        cashFlow: cashFlow,
        strategy: const PromoDeadlineStrategy(),
        startMonth: now,
      );

      expect(result.isFeasible, isTrue,
          reason: 'Minimum payments are coverable, so simulation runs');
      // With only $65 extra/month, Card C ($3,000) cannot be paid off in 3 months
      // Required: $3,000 / 3 = $1,000/mo, but only $65 extra available
      expect(result.allPromosCleared, isFalse,
          reason: 'Cannot clear $3,000 promo with only $65/mo surplus');
      expect(result.promoAlerts, isNotEmpty,
          reason: 'Should generate a promo alert for Card C');
    });

    test('PromoDeadline: extra funds go to Card C first (highest damage)', () {
      final result = engine.run(
        cards: cards,
        cashFlow: cashFlow,
        strategy: const PromoDeadlineStrategy(),
        startMonth: now,
      );

      // Card C should receive more than its minimum in month 1
      final month1 = result.schedule.first;
      final cardCPayment =
          month1.cardPayments.firstWhere((cp) => cp.cardId == 'c');
      expect(cardCPayment.paymentCents, greaterThan(7500),
          reason: 'All surplus should go toward Card C (promo card)');
    });

    test('AvalanchePlus: also prioritizes promo card due to imminent expiry', () {
      final result = engine.run(
        cards: cards,
        cashFlow: cashFlow,
        strategy: const AvalanchePlusStrategy(),
        startMonth: now,
      );

      final month1 = result.schedule.first;
      final cardCPayment =
          month1.cardPayments.firstWhere((cp) => cp.cardId == 'c');
      // Card C has 0% now but 19.99% in 3 months — should get surplus
      expect(cardCPayment.paymentCents, greaterThan(7500));
    });
  });

  group('Budget crisis: infeasible', () {
    test('Returns infeasible when budget < sum of minimums', () {
      final cards = [
        _card(
          id: 'a',
          name: 'Card A',
          balanceCents: 1000000,
          apr: 19.99,
          minimumCents: 30000, // $300
        ),
        _card(
          id: 'b',
          name: 'Card B',
          balanceCents: 500000,
          apr: 24.99,
          minimumCents: 25000, // $250
        ),
      ];

      final cashFlow = CashFlow(
        monthlyIncomeCents: 500000,
        fixedExpensesCents: 0,
        variableExpensesCents: 0,
        debtBudgetCents: 40000, // $400 — less than $550 in minimums
      );

      final result = engine.run(
        cards: cards,
        cashFlow: cashFlow,
        strategy: const AvalanchePlusStrategy(),
        startMonth: now,
      );

      expect(result.isFeasible, isFalse);
      expect(result.infeasibilityReason, isNotNull);
      expect(result.infeasibilityReason, contains('minimum'));
    });
  });

  group('Interest calculation sanity checks', () {
    test('Zero APR card accrues no interest', () {
      final cards = [
        _card(
          id: 'a',
          name: 'Zero APR',
          balanceCents: 100000, // $1,000
          apr: 0.0,
          minimumCents: 2500,
        ),
      ];

      final cashFlow = CashFlow(
        monthlyIncomeCents: 300000,
        fixedExpensesCents: 0,
        variableExpensesCents: 0,
        debtBudgetCents: 50000,
      );

      final result = engine.run(
        cards: cards,
        cashFlow: cashFlow,
        strategy: const AvalanchePlusStrategy(),
        startMonth: now,
      );

      expect(result.totalInterestPaidCents, equals(0));
      expect(result.monthsToDebtFree, equals(2),
          reason: '\$1,000 at \$500/mo takes 2 months');
    });

    test('High APR card accrues interest correctly', () {
      final cards = [
        _card(
          id: 'a',
          name: 'High APR',
          balanceCents: 100000, // $1,000
          apr: 24.0,
          minimumCents: 2500,
        ),
      ];

      final cashFlow = CashFlow(
        monthlyIncomeCents: 300000,
        fixedExpensesCents: 0,
        variableExpensesCents: 0,
        debtBudgetCents: 100000, // $1,000/mo — just over balance
      );

      final result = engine.run(
        cards: cards,
        cashFlow: cashFlow,
        strategy: const AvalanchePlusStrategy(),
        startMonth: now,
      );

      // Paid off in 1 month; interest = $1,000 * 24% / 12 = $20 after payment
      // But we pay the full balance in month 1, so interest on $0 = $0
      expect(result.monthsToDebtFree, equals(1));
      expect(result.totalInterestPaidCents, equals(0),
          reason: 'Full balance paid in month 1, no remaining balance to accrue');
    });
  });
}
