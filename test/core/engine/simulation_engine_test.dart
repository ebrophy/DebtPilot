import 'package:flutter_test/flutter_test.dart';

import 'package:debt_pilot/core/engine/simulation_engine.dart';
import 'package:debt_pilot/core/engine/strategies/avalanche_plus.dart';
import 'package:debt_pilot/core/engine/strategies/promo_deadline.dart';
import 'package:debt_pilot/core/engine/strategies/strategy.dart';
import 'package:debt_pilot/core/models/card_account.dart';
import 'package:debt_pilot/core/models/cash_flow.dart';
import 'package:debt_pilot/core/models/promo_transaction.dart';

void main() {
  final engine = SimulationEngine();
  final now = DateTime(2024, 1, 1);

  // Helper for a plain card (no promo).
  CardAccount _card({
    required String id,
    required String name,
    required int balanceCents,
    required double apr,
    required int minimumCents,
    int creditLimitCents = 1000000,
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
      );

  // Helper for a card whose ENTIRE balance is a single promo segment.
  CardAccount _promoCard({
    required String id,
    required String name,
    required int balanceCents,
    required double apr,
    required int minimumCents,
    required double promoApr,
    required DateTime promoExpiresAt,
    required double postPromoApr,
    int creditLimitCents = 1000000,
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
        promoTransactions: [
          PromoTransaction(
            id: '$id-promo',
            balanceCents: balanceCents,
            promoApr: promoApr,
            expiresAt: promoExpiresAt,
            postPromoApr: postPromoApr,
          ),
        ],
      );

  group('Fixture 1: Simple promo payoff', () {
    // Card A: $3,000 balance, 0% APR, expires in 6 months, post-promo 24.99%
    // Budget: $600/mo
    // Expected: pay ~$500/mo on Card A, done in 6 months, ~$0 interest

    final cards = [
      _promoCard(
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
      _promoCard(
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

      // In month 4, Card A should be paid off.
      final month4 = result.schedule[3];
      final cardAPayment =
          month4.cardPayments.firstWhere((cp) => cp.cardId == 'a');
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

      // First month should put meaningful payment on Card A.
      final month1 = result.schedule.first;
      final cardAPayment =
          month1.cardPayments.firstWhere((cp) => cp.cardId == 'a');
      final cardBPayment =
          month1.cardPayments.firstWhere((cp) => cp.cardId == 'b');

      expect(cardAPayment.paymentCents, greaterThan(cardBPayment.paymentCents),
          reason: 'Promo card should get priority due to high post-promo rate');
    });

    test('Both strategies are feasible and debt-free within reasonable time',
        () {
      for (final strategy in <PayoffStrategy>[
        const AvalanchePlusStrategy(),
        const PromoDeadlineStrategy(),
      ]) {
        final result = engine.run(
          cards: cards,
          cashFlow: cashFlow,
          strategy: strategy,
          startMonth: now,
        );
        expect(result.isFeasible, isTrue,
            reason: '${strategy.name} must be feasible');
        expect(result.monthsToDebtFree, lessThan(24),
            reason: r'$7K debt at $800/mo should clear in under 2 years');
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
      _promoCard(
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

    test(r'Budget is tight but feasible (minimums sum = $435)', () {
      final totalMins =
          cards.fold<int>(0, (s, c) => s + c.minimumPaymentCents);
      expect(totalMins, equals(43500)); // $435 total
      expect(cashFlow.debtBudgetCents, greaterThan(totalMins));
    });

    test('PromoDeadline: flags promo as missed (infeasible to clear in 3 mo)',
        () {
      final result = engine.run(
        cards: cards,
        cashFlow: cashFlow,
        strategy: const PromoDeadlineStrategy(),
        startMonth: now,
      );

      expect(result.isFeasible, isTrue,
          reason: 'Minimum payments are coverable, so simulation runs');
      expect(result.allPromosCleared, isFalse,
          reason: r'Cannot clear $3,000 promo with only $65/mo surplus');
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

      final month1 = result.schedule.first;
      final cardCPayment =
          month1.cardPayments.firstWhere((cp) => cp.cardId == 'c');
      expect(cardCPayment.paymentCents, greaterThan(7500),
          reason: 'All surplus should go toward Card C (promo card)');
    });

    test('AvalanchePlus: also prioritizes promo card due to imminent expiry',
        () {
      final result = engine.run(
        cards: cards,
        cashFlow: cashFlow,
        strategy: const AvalanchePlusStrategy(),
        startMonth: now,
      );

      final month1 = result.schedule.first;
      final cardCPayment =
          month1.cardPayments.firstWhere((cp) => cp.cardId == 'c');
      expect(cardCPayment.paymentCents, greaterThan(7500));
    });
  });

  group('Fixture 4: Stacked promos on one card (PayPal Credit use case)', () {
    // Single card with two stacked 0% promo purchases:
    //   Promo A: $800, expires in 3 months (urgent)
    //   Promo B: $600, expires in 6 months
    //   Non-promo: $200 (remaining balance at standard APR)
    // Total balance: $1,600
    // Post-promo APR: 26.99%
    // Budget: $400/mo

    final promoCard = CardAccount(
      id: 'paypal',
      name: 'PayPal Credit',
      balanceCents: 160000, // $1,600
      apr: 26.99,
      minimumPaymentCents: 2500,
      creditLimitCents: 300000,
      statementCloseDay: 1,
      createdAt: now,
      updatedAt: now,
      promoTransactions: [
        PromoTransaction(
          id: 'pp-1',
          balanceCents: 80000, // $800
          promoApr: 0.0,
          expiresAt: DateTime(2024, 4, 1), // 3 months
          postPromoApr: 26.99,
          label: 'Laptop',
        ),
        PromoTransaction(
          id: 'pp-2',
          balanceCents: 60000, // $600
          promoApr: 0.0,
          expiresAt: DateTime(2024, 7, 1), // 6 months
          postPromoApr: 26.99,
          label: 'Phone',
        ),
      ],
    );

    final cashFlow = CashFlow(
      monthlyIncomeCents: 500000,
      fixedExpensesCents: 0,
      variableExpensesCents: 0,
      debtBudgetCents: 40000, // $400/mo
    );

    test('PromoDeadline clears urgent promo before 3-month deadline', () {
      final result = engine.run(
        cards: [promoCard],
        cashFlow: cashFlow,
        strategy: const PromoDeadlineStrategy(),
        startMonth: now,
      );

      expect(result.isFeasible, isTrue);

      // By month 3 the first tranche ($800) should be gone.
      final month3 = result.schedule[2];
      final payment = month3.cardPayments.first;
      // The balance after month 3 should be ≤ $600 + $200 = $800
      // (the urgent tranche is cleared).
      expect(payment.balanceAfterCents, lessThanOrEqualTo(80000),
          reason: r'Urgent $800 tranche must be paid before its deadline');
    });

    test('No interest accrues on promo tranches while active', () {
      final result = engine.run(
        cards: [promoCard],
        cashFlow: cashFlow,
        strategy: const AvalanchePlusStrategy(),
        startMonth: now,
      );

      expect(result.isFeasible, isTrue);
      // First 3 months: both tranches are active at 0%, non-promo at 26.99%.
      // Non-promo balance is only $200, so only that portion accrues interest.
      final threeMonthInterest = result.schedule
          .take(3)
          .fold<int>(0, (s, m) => s + m.totalInterestCents);
      // $200 * 26.99% / 12 ≈ $4.50/mo × 3 months ≈ $13.50 → ≈ 1350 cents
      // Much less than the $1,400 in 0% promo tranches would cost at 26.99%.
      expect(threeMonthInterest, lessThan(1600));
      expect(threeMonthInterest, greaterThan(0));
    });

    test('Promo alert fires for second tranche if budget too tight', () {
      // Tight budget: $250/mo — can barely cover minimums let alone $800 in 3mo
      final tightFlow = CashFlow(
        monthlyIncomeCents: 300000,
        fixedExpensesCents: 0,
        variableExpensesCents: 0,
        debtBudgetCents: 25000, // $250/mo
      );
      final result = engine.run(
        cards: [promoCard],
        cashFlow: tightFlow,
        strategy: const PromoDeadlineStrategy(),
        startMonth: now,
      );

      expect(result.isFeasible, isTrue);
      expect(result.allPromosCleared, isFalse);
      expect(result.promoAlerts, isNotEmpty);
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
          reason: r'$1,000 at $500/mo takes 2 months');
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

      // Full balance paid in month 1; interest accrues on $0 → $0.
      expect(result.monthsToDebtFree, equals(1));
      expect(result.totalInterestPaidCents, equals(0),
          reason:
              'Full balance paid in month 1, no remaining balance to accrue');
    });
  });
}
