import 'package:intl/intl.dart';

abstract final class Formatters {
  static String compactNumber(num? value) {
    if (value == null) return '—';
    return NumberFormat.compact().format(value);
  }

  static String percentage(double? value) {
    if (value == null) return '—';
    return '${value.toStringAsFixed(1)}%';
  }

  static String currency(double? value, {String symbol = r'$'}) {
    if (value == null) return '—';
    return NumberFormat.currency(symbol: symbol, decimalDigits: 0).format(value);
  }

  static String shortDate(DateTime? date) {
    if (date == null) return '—';
    return DateFormat('MMM d, y').format(date);
  }

  static String dateTime(DateTime? date) {
    if (date == null) return '—';
    return DateFormat('MMM d, y • HH:mm').format(date);
  }
}
