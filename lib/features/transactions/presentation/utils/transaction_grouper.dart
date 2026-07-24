import '../../../../domain/entities/transaction.dart';
import '../../../../core/constants/app_strings.dart';

/// A labelled bucket of transactions for grouped lists.
class TransactionGroup {
  const TransactionGroup({
    required this.label,
    required this.transactions,
  });

  final String label;
  final List<Transaction> transactions;
}

/// Groups transactions into Today / Yesterday / Earlier sections.
abstract final class TransactionGrouper {
  static List<TransactionGroup> group(List<Transaction> transactions) {
    if (transactions.isEmpty) return [];

    final buckets = <String, List<Transaction>>{};
    final order = <String>[];

    for (final transaction in transactions) {
      final label = _labelFor(transaction.date);
      if (!buckets.containsKey(label)) {
        buckets[label] = [];
        order.add(label);
      }
      buckets[label]!.add(transaction);
    }

    return order
        .map((label) => TransactionGroup(label: label, transactions: buckets[label]!))
        .toList();
  }

  static String _labelFor(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final target = DateTime(date.year, date.month, date.day);

    if (target == today) return AppStrings.today;
    if (target == yesterday) return AppStrings.yesterday;
    return AppStrings.earlier;
  }
}
