import 'package:intl/intl.dart';

/// Formats dates for transaction lists and detail views.
abstract final class DateFormatter {
  static String formatTransactionDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final target = DateTime(date.year, date.month, date.day);

    if (target == today) {
      return 'Today, ${DateFormat.jm().format(date)}';
    }
    if (target == yesterday) {
      return 'Yesterday, ${DateFormat.jm().format(date)}';
    }
    if (now.difference(date).inDays < 7) {
      return DateFormat('EEEE, h:mm a').format(date);
    }
    return DateFormat('MMM d, yyyy').format(date);
  }

  static String formatShort(DateTime date) {
    return DateFormat('MMM d, yyyy').format(date);
  }

  static String formatDetail(DateTime date) {
    return DateFormat('EEEE, MMM d, yyyy · h:mm a').format(date);
  }
}
