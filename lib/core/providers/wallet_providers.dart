import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/transaction.dart';
import '../../domain/entities/wallet.dart';
import 'repository_providers.dart';
import 'transaction_providers.dart';

/// Fetches all wallets from the repository.
final walletsProvider = FutureProvider<List<Wallet>>((ref) {
  return ref.watch(walletRepositoryProvider).getWallets();
});

/// Aggregated balance across all wallets.
final totalBalanceProvider = FutureProvider<double>((ref) {
  return ref.watch(walletRepositoryProvider).getTotalBalance();
});

/// Transactions filtered by wallet — used in wallet detail sheet.
final walletTransactionsProvider =
    FutureProvider.family<List<Transaction>, String>((ref, walletId) async {
  final transactions = await ref.watch(transactionsProvider.future);
  return transactions.where((t) => t.walletId == walletId).take(5).toList();
});
