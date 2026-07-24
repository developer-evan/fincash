import 'package:flutter_test/flutter_test.dart';

import 'package:fincash/core/errors/app_exception.dart';
import 'package:fincash/core/errors/failures.dart';
import 'package:fincash/data/datasources/dummy_auth_data.dart';
import 'package:fincash/data/datasources/dummy_transaction_data.dart';
import 'package:fincash/data/datasources/dummy_wallet_data.dart';
import 'package:fincash/data/repositories/auth_repository_impl.dart';
import 'package:fincash/data/repositories/transaction_repository_impl.dart';
import 'package:fincash/data/repositories/wallet_repository_impl.dart';
import 'package:fincash/domain/entities/transaction.dart';

void main() {
  group('DummyAuthData', () {
    late DummyAuthData authData;

    setUp(() {
      authData = DummyAuthData();
    });

    test('login succeeds with demo credentials', () {
      final user = authData.login(
        email: 'demo@fincash.com',
        password: 'password123',
      );

      expect(user.fullName, 'Alex Johnson');
      expect(authData.currentUser?.email, 'demo@fincash.com');
    });

    test('login fails with wrong password', () {
      expect(
        () => authData.login(email: 'demo@fincash.com', password: 'wrong'),
        throwsStateError,
      );
    });
  });

  group('WalletRepositoryImpl', () {
    test('getTotalBalance returns sum of seed wallets', () async {
      final repo = WalletRepositoryImpl(DummyWalletData());
      final total = await repo.getTotalBalance();

      expect(total, 4250 + 12800 + 890);
    });

    test('getWallets returns 3 wallets', () async {
      final repo = WalletRepositoryImpl(DummyWalletData());
      final wallets = await repo.getWallets();

      expect(wallets.length, 3);
      expect(wallets.map((w) => w.name), contains('Main'));
    });
  });

  group('TransactionRepositoryImpl', () {
    late DummyWalletData walletData;
    late DummyTransactionData transactionData;
    late TransactionRepositoryImpl repo;

    setUp(() {
      walletData = DummyWalletData();
      transactionData = DummyTransactionData();
      repo = TransactionRepositoryImpl(transactionData, walletData);
    });

    test('getTransactions returns 15 seed transactions', () async {
      final transactions = await repo.getTransactions();
      expect(transactions.length, 15);
    });

    test('getRecipients returns 8 recipients', () async {
      final recipients = await repo.getRecipients();
      expect(recipients.length, 8);
    });

    test('sendMoney deducts balance and adds transaction', () async {
      final balanceBefore = walletData.getById('wallet_main').balance;

      final txn = await repo.sendMoney(
        walletId: 'wallet_main',
        recipientId: 'recipient_1',
        amount: 100,
      );

      final balanceAfter = walletData.getById('wallet_main').balance;
      expect(balanceAfter, balanceBefore - 100);
      expect(txn.type, TransactionType.debit);
      expect(txn.title, contains('Sarah Miller'));
    });

    test('sendMoney throws on insufficient balance', () async {
      expect(
        () => repo.sendMoney(
          walletId: 'wallet_main',
          recipientId: 'recipient_1',
          amount: 999999,
        ),
        throwsA(isA<AppException>().having(
          (e) => e.failure,
          'failure',
          isA<InsufficientBalanceFailure>(),
        )),
      );
    });
  });

  group('AuthRepositoryImpl', () {
    test('login returns user entity', () async {
      final repo = AuthRepositoryImpl(DummyAuthData());
      final user = await repo.login(
        email: 'demo@fincash.com',
        password: 'password123',
      );

      expect(user.email, 'demo@fincash.com');
      expect(user.accountNumber, 'FC-2024-789012');
    });

    test('login throws AppException on invalid credentials', () async {
      final repo = AuthRepositoryImpl(DummyAuthData());

      expect(
        () => repo.login(email: 'demo@fincash.com', password: 'bad'),
        throwsA(isA<AppException>().having(
          (e) => e.failure,
          'failure',
          isA<AuthFailure>(),
        )),
      );
    });
  });
}
