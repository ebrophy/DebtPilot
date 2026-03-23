import 'package:flutter_test/flutter_test.dart';

import 'package:debt_pilot/core/utils/interest_calc.dart';

void main() {
  group('InterestCalc.monthlyInterestCents', () {
    test('zero balance returns zero', () {
      expect(InterestCalc.monthlyInterestCents(0, 24.0), equals(0));
    });

    test('zero APR returns zero', () {
      expect(InterestCalc.monthlyInterestCents(100000, 0.0), equals(0));
    });

    test(r'24% APR on $1,000 balance = $20/mo', () {
      // $1,000 * 24% / 12 = $20.00
      final interest = InterestCalc.monthlyInterestCents(100000, 24.0);
      expect(interest, equals(2000)); // $20.00 in cents
    });

    test(r'19.99% APR on $5,000 balance', () {
      // $5,000 * 19.99% / 12 ≈ $83.29
      final interest = InterestCalc.monthlyInterestCents(500000, 19.99);
      expect(interest, inInclusiveRange(8300, 8400));
    });
  });

  group('InterestCalc.projectedInterestCents', () {
    test('zero months returns zero', () {
      expect(InterestCalc.projectedInterestCents(100000, 24.0, 0), equals(0));
    });

    test('accumulates over multiple months', () {
      final oneMonth = InterestCalc.projectedInterestCents(100000, 24.0, 1);
      final twoMonths = InterestCalc.projectedInterestCents(100000, 24.0, 2);
      expect(twoMonths, greaterThan(oneMonth * 2),
          reason: 'Compounding: interest accrues on interest');
    });
  });

  group('InterestCalc.requiredMonthlyPayment', () {
    test('zero APR splits balance evenly', () {
      final payment = InterestCalc.requiredMonthlyPayment(120000, 0.0, 6);
      expect(payment, equals(20000)); // $200/mo for $1,200 over 6 months
    });

    test('positive APR requires more than balance/months', () {
      final naivePayment = 100000 ~/ 12; // ~$83/mo
      final amortized =
          InterestCalc.requiredMonthlyPayment(100000, 24.0, 12);
      expect(amortized, greaterThan(naivePayment),
          reason: 'Must include interest component');
    });

    test('zero months returns zero', () {
      expect(InterestCalc.requiredMonthlyPayment(100000, 24.0, 0), equals(0));
    });
  });
}
