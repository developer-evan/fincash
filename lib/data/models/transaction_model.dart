import '../../domain/entities/transaction.dart';

class TransactionModel {
  const TransactionModel({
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

  Transaction toEntity() {
    return Transaction(
      id: id,
      title: title,
      subtitle: subtitle,
      amount: amount,
      type: type,
      date: date,
      walletId: walletId,
      status: status,
      recipientId: recipientId,
    );
  }

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String? ?? '',
      amount: (json['amount'] as num).toDouble(),
      type: _typeFromString(json['type'] as String),
      date: DateTime.parse(json['date'] as String),
      walletId: json['walletId'] as String,
      status: _statusFromString(json['status'] as String),
      recipientId: json['recipientId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'amount': amount,
      'type': type.name,
      'date': date.toIso8601String(),
      'walletId': walletId,
      'status': status.name,
      'recipientId': recipientId,
    };
  }

  static TransactionType _typeFromString(String value) {
    return TransactionType.values.firstWhere(
      (type) => type.name == value,
      orElse: () => TransactionType.debit,
    );
  }

  static TransactionStatus _statusFromString(String value) {
    return TransactionStatus.values.firstWhere(
      (status) => status.name == value,
      orElse: () => TransactionStatus.completed,
    );
  }
}
