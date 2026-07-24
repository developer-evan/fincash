import '../../domain/entities/transaction.dart';
import '../models/recipient_model.dart';
import '../models/transaction_model.dart';

/// In-memory transactions and recipients store.
class DummyTransactionData {
  DummyTransactionData() {
    _transactions = List<TransactionModel>.from(_seedTransactions());
    _recipients = List<RecipientModel>.from(_seedRecipients);
  }

  late List<TransactionModel> _transactions;
  late List<RecipientModel> _recipients;

  static const List<RecipientModel> _seedRecipients = [
    RecipientModel(
      id: 'recipient_1',
      name: 'Sarah Miller',
      accountOrPhone: '+1 555 0101',
      avatarUrl: '',
    ),
    RecipientModel(
      id: 'recipient_2',
      name: 'James Wilson',
      accountOrPhone: '+1 555 0102',
      avatarUrl: '',
    ),
    RecipientModel(
      id: 'recipient_3',
      name: 'Netflix',
      accountOrPhone: 'merchant_netflix',
      avatarUrl: '',
    ),
    RecipientModel(
      id: 'recipient_4',
      name: 'Spotify',
      accountOrPhone: 'merchant_spotify',
      avatarUrl: '',
    ),
    RecipientModel(
      id: 'recipient_5',
      name: 'City Power Co.',
      accountOrPhone: 'utility_power',
      avatarUrl: '',
    ),
    RecipientModel(
      id: 'recipient_6',
      name: 'Metro Water',
      accountOrPhone: 'utility_water',
      avatarUrl: '',
    ),
    RecipientModel(
      id: 'recipient_7',
      name: 'Emma Davis',
      accountOrPhone: '+1 555 0107',
      avatarUrl: '',
    ),
    RecipientModel(
      id: 'recipient_8',
      name: 'Amazon',
      accountOrPhone: 'merchant_amazon',
      avatarUrl: '',
    ),
  ];

  static List<TransactionModel> _seedTransactions() {
    final now = DateTime.now();

    return [
      TransactionModel(
        id: 'txn_1',
        title: 'Salary Deposit',
        subtitle: 'Monthly salary',
        amount: 3200,
        type: TransactionType.credit,
        date: now.subtract(const Duration(hours: 2)),
        walletId: 'wallet_main',
        status: TransactionStatus.completed,
      ),
      TransactionModel(
        id: 'txn_2',
        title: 'Netflix Subscription',
        subtitle: 'Entertainment',
        amount: 15.99,
        type: TransactionType.debit,
        date: now.subtract(const Duration(days: 1)),
        walletId: 'wallet_main',
        status: TransactionStatus.completed,
        recipientId: 'recipient_3',
      ),
      TransactionModel(
        id: 'txn_3',
        title: 'Coffee Shop',
        subtitle: 'Food & drink',
        amount: 4.50,
        type: TransactionType.debit,
        date: now.subtract(const Duration(days: 2)),
        walletId: 'wallet_main',
        status: TransactionStatus.completed,
      ),
      TransactionModel(
        id: 'txn_4',
        title: 'Transfer to Savings',
        subtitle: 'Internal transfer',
        amount: 500,
        type: TransactionType.debit,
        date: now.subtract(const Duration(days: 3)),
        walletId: 'wallet_main',
        status: TransactionStatus.completed,
      ),
      TransactionModel(
        id: 'txn_5',
        title: 'Savings Deposit',
        subtitle: 'From Main wallet',
        amount: 500,
        type: TransactionType.credit,
        date: now.subtract(const Duration(days: 3)),
        walletId: 'wallet_savings',
        status: TransactionStatus.completed,
      ),
      TransactionModel(
        id: 'txn_6',
        title: 'Spotify Premium',
        subtitle: 'Subscription',
        amount: 9.99,
        type: TransactionType.debit,
        date: now.subtract(const Duration(days: 5)),
        walletId: 'wallet_main',
        status: TransactionStatus.completed,
        recipientId: 'recipient_4',
      ),
      TransactionModel(
        id: 'txn_7',
        title: 'Sent to Sarah Miller',
        subtitle: 'Personal transfer',
        amount: 120,
        type: TransactionType.debit,
        date: now.subtract(const Duration(days: 6)),
        walletId: 'wallet_main',
        status: TransactionStatus.completed,
        recipientId: 'recipient_1',
      ),
      TransactionModel(
        id: 'txn_8',
        title: 'Electric Bill',
        subtitle: 'Utilities',
        amount: 85.40,
        type: TransactionType.debit,
        date: now.subtract(const Duration(days: 8)),
        walletId: 'wallet_main',
        status: TransactionStatus.completed,
        recipientId: 'recipient_5',
      ),
      TransactionModel(
        id: 'txn_9',
        title: 'Freelance Payment',
        subtitle: 'Client project',
        amount: 750,
        type: TransactionType.credit,
        date: now.subtract(const Duration(days: 10)),
        walletId: 'wallet_business',
        status: TransactionStatus.completed,
      ),
      TransactionModel(
        id: 'txn_10',
        title: 'Amazon Purchase',
        subtitle: 'Shopping',
        amount: 67.25,
        type: TransactionType.debit,
        date: now.subtract(const Duration(days: 12)),
        walletId: 'wallet_main',
        status: TransactionStatus.completed,
        recipientId: 'recipient_8',
      ),
      TransactionModel(
        id: 'txn_11',
        title: 'Water Bill',
        subtitle: 'Utilities',
        amount: 42.10,
        type: TransactionType.debit,
        date: now.subtract(const Duration(days: 14)),
        walletId: 'wallet_main',
        status: TransactionStatus.completed,
        recipientId: 'recipient_6',
      ),
      TransactionModel(
        id: 'txn_12',
        title: 'Sent to James Wilson',
        subtitle: 'Split dinner',
        amount: 45,
        type: TransactionType.debit,
        date: now.subtract(const Duration(days: 16)),
        walletId: 'wallet_main',
        status: TransactionStatus.completed,
        recipientId: 'recipient_2',
      ),
      TransactionModel(
        id: 'txn_13',
        title: 'Interest Earned',
        subtitle: 'Savings interest',
        amount: 12.35,
        type: TransactionType.credit,
        date: now.subtract(const Duration(days: 20)),
        walletId: 'wallet_savings',
        status: TransactionStatus.completed,
      ),
      TransactionModel(
        id: 'txn_14',
        title: 'Grocery Store',
        subtitle: 'Weekly shopping',
        amount: 98.76,
        type: TransactionType.debit,
        date: now.subtract(const Duration(days: 25)),
        walletId: 'wallet_main',
        status: TransactionStatus.completed,
      ),
      TransactionModel(
        id: 'txn_15',
        title: 'Sent to Emma Davis',
        subtitle: 'Birthday gift',
        amount: 50,
        type: TransactionType.debit,
        date: now.subtract(const Duration(days: 28)),
        walletId: 'wallet_savings',
        status: TransactionStatus.completed,
        recipientId: 'recipient_7',
      ),
    ];
  }

  List<TransactionModel> getAll({TransactionType? type}) {
    final sorted = _transactions.map((t) => TransactionModel.fromJson(t.toJson())).toList()
      ..sort((a, b) => b.date.compareTo(a.date));

    if (type == null) return sorted;
    return sorted.where((t) => t.type == type).toList();
  }

  List<RecipientModel> getRecipients() {
    return List<RecipientModel>.from(_recipients);
  }

  RecipientModel getRecipientById(String id) {
    return _recipients.firstWhere(
      (r) => r.id == id,
      orElse: () => throw StateError('Recipient not found'),
    );
  }

  TransactionModel addSendTransaction({
    required String walletId,
    required String recipientId,
    required double amount,
    String? note,
  }) {
    final recipient = getRecipientById(recipientId);
    final transaction = TransactionModel(
      id: 'txn_${DateTime.now().millisecondsSinceEpoch}',
      title: 'Sent to ${recipient.name}',
      subtitle: note ?? 'Transfer',
      amount: amount,
      type: TransactionType.debit,
      date: DateTime.now(),
      walletId: walletId,
      status: TransactionStatus.completed,
      recipientId: recipientId,
    );

    _transactions.insert(0, transaction);
    return transaction;
  }
}
