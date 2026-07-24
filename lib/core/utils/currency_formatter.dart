import 'package:intl/intl.dart';

/// Formats monetary values for display across the app.
abstract final class CurrencyFormatter {
  static String format(
    double amount, {
    String symbol = r'$',
    bool showSign = false,
  }) {
    final formatter = NumberFormat('#,##0.00', 'en_US');
    final formatted = formatter.format(amount.abs());

    if (showSign) {
      final sign = amount >= 0 ? '+' : '-';
      return '$sign$symbol$formatted';
    }

    if (amount < 0) {
      return '-$symbol$formatted';
    }

    return '$symbol$formatted';
  }

  static String symbolFor(String currencyCode) {
    return switch (currencyCode.toUpperCase()) {
      'USD' => r'$',
      'EUR' => '€',
      'GBP' => '£',
      'KES' => 'KSh ',
      _ => '$currencyCode ',
    };
  }
}
