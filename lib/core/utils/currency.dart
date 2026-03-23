import 'package:intl/intl.dart';

/// Currency formatting utilities. All values are stored in cents (integers).
class Currency {
  Currency._();

  static final _formatter = NumberFormat.currency(
    locale: 'en_US',
    symbol: r'$',
  );

  static final _compactFormatter = NumberFormat.compactCurrency(
    locale: 'en_US',
    symbol: r'$',
    decimalDigits: 0,
  );

  /// Format cents as a USD string: 123456 → "$1,234.56"
  static String format(int cents) {
    return _formatter.format(cents / 100);
  }

  /// Format cents in compact form: 123456 → "$1.2K"
  static String formatCompact(int cents) {
    return _compactFormatter.format(cents / 100);
  }

  /// Parse a currency string to cents: "$1,234.56" → 123456
  static int parse(String value) {
    final cleaned = value.replaceAll(RegExp(r'[^\d.]'), '');
    if (cleaned.isEmpty) return 0;
    final dollars = double.tryParse(cleaned) ?? 0.0;
    return (dollars * 100).round();
  }

  /// Safe subtraction clamped to zero.
  static int subtract(int from, int amount) {
    return (from - amount).clamp(0, from);
  }
}

extension CurrencyExtension on int {
  /// Format this cent value as USD: 123456.toCurrency() → "$1,234.56"
  String toCurrency() => Currency.format(this);

  /// Format this cent value in compact form.
  String toCurrencyCompact() => Currency.formatCompact(this);
}
