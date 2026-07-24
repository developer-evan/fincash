import '../../core/errors/app_exception.dart';
import '../../core/errors/failures.dart';
import '../../core/utils/network_delay.dart';
import '../../domain/entities/recipient.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/dummy_transaction_data.dart';
import '../datasources/dummy_wallet_data.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  TransactionRepositoryImpl(this._transactionData, this._walletData);

  final DummyTransactionData _transactionData;
  final DummyWalletData _walletData;

  @override
  Future<List<Transaction>> getTransactions({TransactionType? type}) async {
    await simulateNetworkDelay();
    return _transactionData
        .getAll(type: type)
        .map((t) => t.toEntity())
        .toList();
  }

  @override
  Future<List<Recipient>> getRecipients() async {
    await simulateNetworkDelay();
    return _transactionData
        .getRecipients()
        .map((r) => r.toEntity())
        .toList();
  }

  @override
  Future<Transaction> sendMoney({
    required String walletId,
    required String recipientId,
    required double amount,
    String? note,
  }) async {
    await simulateNetworkDelay();

    if (amount <= 0) {
      throw const AppException(ValidationFailure('Amount must be greater than 0'));
    }

    try {
      _walletData.deductBalance(walletId: walletId, amount: amount);
    } on StateError catch (e) {
      if (e.message == 'Insufficient funds') {
        throw const AppException(
          InsufficientBalanceFailure('Insufficient funds in this wallet'),
        );
      }
      throw AppException(NotFoundFailure(e.message));
    }

    try {
      return _transactionData
          .addSendTransaction(
            walletId: walletId,
            recipientId: recipientId,
            amount: amount,
            note: note,
          )
          .toEntity();
    } on StateError catch (e) {
      throw AppException(NotFoundFailure(e.message));
    }
  }
}
