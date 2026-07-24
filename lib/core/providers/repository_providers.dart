import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/dummy_auth_data.dart';
import '../../data/datasources/dummy_transaction_data.dart';
import '../../data/datasources/dummy_wallet_data.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/transaction_repository_impl.dart';
import '../../data/repositories/wallet_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../../domain/repositories/wallet_repository.dart';

// ── Data sources (singletons for shared in-memory state) ──

final dummyAuthDataProvider = Provider<DummyAuthData>((ref) {
  return DummyAuthData();
});

final dummyWalletDataProvider = Provider<DummyWalletData>((ref) {
  return DummyWalletData();
});

final dummyTransactionDataProvider = Provider<DummyTransactionData>((ref) {
  return DummyTransactionData();
});

// ── Repository providers ──

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.watch(dummyAuthDataProvider));
});

final walletRepositoryProvider = Provider<WalletRepository>((ref) {
  return WalletRepositoryImpl(ref.watch(dummyWalletDataProvider));
});

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  return TransactionRepositoryImpl(
    ref.watch(dummyTransactionDataProvider),
    ref.watch(dummyWalletDataProvider),
  );
});
