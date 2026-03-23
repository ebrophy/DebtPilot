import 'dart:math' as math;

class InterestCalc {
  InterestCalc._();

  /// Monthly interest in cents, rounded down to nearest cent.
  ///
  /// Formula: balance * (apr / 100) / 12
  /// Interest is accrued AFTER payments are applied.
  static int monthlyInterestCents(int balanceCents, double apr) {
    if (balanceCents <= 0 || apr <= 0) return 0;

    final rate = apr / 100 / 12;
    final interest = balanceCents * rate;
    return interest.floor();
  }

  /// Daily interest in cents, for precise day-based calculations.
  static int dailyInterestCents(int balanceCents, double apr) {
    if (balanceCents <= 0 || apr <= 0) return 0;

    final rate = apr / 100 / 365;
    final interest = balanceCents * rate;
    return interest.floor();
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

    final monthlyRate = apr / 100 / 12;
    final factor = math.pow(1 + monthlyRate, months).toDouble();
    final denominator = factor - 1;

    if (denominator == 0) return balanceCents;

    final payment = balanceCents * monthlyRate * factor / denominator;
    return payment.ceil();
  }
}
