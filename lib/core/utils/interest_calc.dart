import 'package:decimal/decimal.dart';

/// Precise interest calculations using [Decimal] to avoid floating-point drift.
class InterestCalc {
  InterestCalc._();

  /// Monthly interest in cents, rounded down to nearest cent.
  ///
  /// Formula: balance * (apr / 100) / 12
  /// Interest is accrued AFTER payments are applied.
  static int monthlyInterestCents(int balanceCents, double apr) {
    if (balanceCents <= 0 || apr <= 0) return 0;

    final balance = Decimal.fromInt(balanceCents);
    final rate = Decimal.parse(apr.toString()) /
        Decimal.fromInt(100) /
        Decimal.fromInt(12);
    final interest = balance * rate;
    return interest.floor().toInt();
  }

  /// Daily interest in cents, for precise day-based calculations.
  static int dailyInterestCents(int balanceCents, double apr) {
    if (balanceCents <= 0 || apr <= 0) return 0;

    final balance = Decimal.fromInt(balanceCents);
    final rate = Decimal.parse(apr.toString()) /
        Decimal.fromInt(100) /
        Decimal.fromInt(365);
    final interest = balance * rate;
    return interest.floor().toInt();
  }

  /// Total interest over [months] months at a fixed balance and APR.
  /// Used for promo impact estimation.
  static int projectedInterestCents(
    int balanceCents,
    double apr,
    int months,
  ) {
    if (months <= 0) return 0;

    var runningBalance = balanceCents;
    var totalInterest = 0;

    for (var i = 0; i < months; i++) {
      final interest = monthlyInterestCents(runningBalance, apr);
      totalInterest += interest;
      runningBalance += interest;
    }

    return totalInterest;
  }

  /// Minimum required monthly payment to pay off [balanceCents] in [months].
  /// Uses the standard amortization formula.
  static int requiredMonthlyPayment(int balanceCents, double apr, int months) {
    if (months <= 0 || balanceCents <= 0) return 0;
    if (apr == 0) {
      // No interest — simple division
      return (balanceCents / months).ceil();
    }

    final r = Decimal.parse(apr.toString()) /
        Decimal.fromInt(100) /
        Decimal.fromInt(12);
    final balance = Decimal.fromInt(balanceCents);

    // PMT = P * r * (1 + r)^n / ((1 + r)^n - 1)
    final onePlusR = Decimal.one + r;

    // Compute (1+r)^n using double for the exponent, then convert back
    final onePlusRDouble = double.parse(onePlusR.toString());
    final factor = Decimal.parse(
      onePlusRDouble
          .toDouble()
          .pow(months)
          .toStringAsFixed(10),
    );
    final numerator = balance * r * factor;
    final denominator = factor - Decimal.one;

    if (denominator == Decimal.zero) return balanceCents;

    final pmt = numerator / denominator;
    return pmt.ceil().toInt();
  }
}

extension _DoubleEx on double {
  double pow(int exponent) {
    var result = 1.0;
    for (var i = 0; i < exponent; i++) {
      result *= this;
    }
    return result;
  }
}
