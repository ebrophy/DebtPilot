extension DoubleExtensions on double {
  /// Format as percentage: 24.99 → "24.99%"
  String toPercentage({int decimals = 2}) => '${toStringAsFixed(decimals)}%';
}

extension IntExtensions on int {
  /// Format as dollars: 1234 cents → "$12.34"
  String toDollars() {
    final dollars = this ~/ 100;
    final cents = (this % 100).abs();
    return '\$$dollars.${cents.toString().padLeft(2, '0')}';
  }
}
