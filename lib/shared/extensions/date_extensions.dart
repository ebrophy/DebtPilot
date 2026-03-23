import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  static final _monthYear = DateFormat('MMM yyyy');
  static final _shortDate = DateFormat('MMM d');
  static final _fullDate = DateFormat('MMMM d, yyyy');

  String toMonthYear() => _monthYear.format(this);
  String toShortDate() => _shortDate.format(this);
  String toFullDate() => _fullDate.format(this);

  bool isSameMonth(DateTime other) =>
      year == other.year && month == other.month;

  /// Days remaining until [other].
  int daysUntil(DateTime other) => other.difference(this).inDays;

  /// Months remaining until [other] (ceiling).
  int monthsUntil(DateTime other) {
    final diff = other.difference(this);
    return (diff.inDays / 30.44).ceil();
  }
}
