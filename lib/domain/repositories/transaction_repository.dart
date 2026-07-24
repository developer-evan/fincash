import '../entities/recipient.dart';
import '../entities/transaction.dart';

abstract class TransactionRepository {
  Future<List<Transaction>> getTransactions({TransactionType? type});

  Future<List<Recipient>> getRecipients();

  Future<Transaction> sendMoney({
    required String walletId,
    required String recipientId,
    required double amount,
    String? note,
  });
}
