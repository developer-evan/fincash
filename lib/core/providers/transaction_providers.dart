import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/recipient.dart';
import '../../domain/entities/transaction.dart';
import 'repository_providers.dart';

/// Last five transactions for the home feed.
final recentTransactionsProvider = FutureProvider<List<Transaction>>((ref) async {
  final transactions = await ref.watch(transactionsProvider.future);
  return transactions.take(5).toList();
});

/// All transactions, newest first.
final transactionsProvider = FutureProvider<List<Transaction>>((ref) {
  return ref.watch(transactionRepositoryProvider).getTransactions();
});

/// Filtered transactions by type — pass [TransactionType.credit] or [debit].
final filteredTransactionsProvider =
    FutureProvider.family<List<Transaction>, TransactionType?>((ref, type) {
  return ref.watch(transactionRepositoryProvider).getTransactions(type: type);
});

/// Recipients available for send-money flow.
final recipientsProvider = FutureProvider<List<Recipient>>((ref) {
  return ref.watch(transactionRepositoryProvider).getRecipients();
});

/// Active wallet selected during send-money (Step 9).
final selectedWalletProvider = StateProvider<String?>((ref) => null);
