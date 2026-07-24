import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fincash/core/errors/app_exception.dart';
import 'package:fincash/core/providers/repository_providers.dart';
import 'package:fincash/data/datasources/dummy_transaction_data.dart';
import 'package:fincash/data/datasources/dummy_wallet_data.dart';
import 'package:fincash/data/repositories/transaction_repository_impl.dart';
import 'package:fincash/domain/entities/recipient.dart';
import 'package:fincash/domain/entities/wallet.dart';
import 'package:fincash/features/send_money/presentation/providers/send_money_provider.dart';

void main() {
  group('SendMoneyNotifier', () {
    late ProviderContainer container;
    late DummyWalletData walletData;
    late DummyTransactionData transactionData;

    const mainWallet = Wallet(
      id: 'wallet_main',
      name: 'Main',
      balance: 4250,
      currency: 'USD',
      icon: 'wallet',
    );

    const recipient = Recipient(
      id: 'recipient_1',
      name: 'Sarah Miller',
      accountOrPhone: '+1 555 0101',
      avatarUrl: '',
    );

    setUp(() {
      walletData = DummyWalletData();
      transactionData = DummyTransactionData();
      container = ProviderContainer(
        overrides: [
          dummyWalletDataProvider.overrideWithValue(walletData),
          dummyTransactionDataProvider.overrideWithValue(transactionData),
          transactionRepositoryProvider.overrideWith(
            (ref) => TransactionRepositoryImpl(
              ref.watch(dummyTransactionDataProvider),
              ref.watch(dummyWalletDataProvider),
            ),
          ),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('initDefaultWallet selects first wallet when none selected', () {
      final notifier = container.read(sendMoneyProvider.notifier);

      notifier.initDefaultWallet([mainWallet]);

      expect(container.read(sendMoneyProvider).walletId, 'wallet_main');
    });

    test('validateForConfirm rejects insufficient balance', () {
      final notifier = container.read(sendMoneyProvider.notifier);

      notifier.selectRecipient(recipient.id);
      notifier.selectWallet(mainWallet.id);
      notifier.setAmount('999999');

      expect(
        notifier.validateForConfirm(wallet: mainWallet),
        'Insufficient funds in this wallet',
      );
    });

    test('submit sends money and stores completed transaction', () async {
      final notifier = container.read(sendMoneyProvider.notifier);

      notifier.selectRecipient(recipient.id);
      notifier.selectWallet(mainWallet.id);
      notifier.setAmount('50');
      notifier.setNote('Lunch');

      final txn = await notifier.submit(recipient: recipient, wallet: mainWallet);

      final state = container.read(sendMoneyProvider);
      expect(state.isSubmitting, isFalse);
      expect(state.completedTransaction?.id, txn.id);
      expect(txn.amount, 50);
      expect(walletData.getById('wallet_main').balance, 4250 - 50);
    });

    test('submit throws when validation fails', () async {
      final notifier = container.read(sendMoneyProvider.notifier);
      notifier.selectRecipient(recipient.id);
      notifier.setAmount('100');

      expect(
        () => notifier.submit(recipient: recipient, wallet: mainWallet),
        throwsA(isA<AppException>()),
      );
    });

    test('reset clears draft state', () {
      final notifier = container.read(sendMoneyProvider.notifier);

      notifier.selectRecipient(recipient.id);
      notifier.selectWallet(mainWallet.id);
      notifier.setAmount('25');
      notifier.reset();

      final state = container.read(sendMoneyProvider);
      expect(state.recipientId, isNull);
      expect(state.walletId, isNull);
      expect(state.amount, isEmpty);
      expect(state.completedTransaction, isNull);
    });
  });
}
