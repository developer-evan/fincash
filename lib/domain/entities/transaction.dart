enum TransactionType { credit, debit }

enum TransactionStatus { completed, pending, failed }

class Transaction {
  const Transaction({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.type,
    required this.date,
    required this.walletId,
    required this.status,
    this.recipientId,
  });

  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final TransactionType type;
  final DateTime date;
  final String walletId;
  final TransactionStatus status;
  final String? recipientId;

  bool get isCredit => type == TransactionType.credit;
}
