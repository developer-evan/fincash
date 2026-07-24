import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/transaction_providers.dart';
import '../../../../domain/entities/transaction.dart';
import '../models/transaction_filter.dart';

/// Selected activity tab filter.
final transactionFilterProvider =
    StateProvider<TransactionFilter>((ref) => TransactionFilter.all);

/// Transactions for the activity screen based on the active filter.
final activityTransactionsProvider = FutureProvider<List<Transaction>>((ref) {
  final filter = ref.watch(transactionFilterProvider);
  return ref.watch(filteredTransactionsProvider(filter.type).future);
});

extension TransactionFilterX on TransactionFilter {
  TransactionType? get type => switch (this) {
        TransactionFilter.all => null,
        TransactionFilter.income => TransactionType.credit,
        TransactionFilter.expense => TransactionType.debit,
      };
}
