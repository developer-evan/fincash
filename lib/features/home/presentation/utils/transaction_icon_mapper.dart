import 'package:flutter/material.dart';

import '../../../../domain/entities/transaction.dart';

/// Maps transaction titles to contextual icons for the home feed.
abstract final class TransactionIconMapper {
  static IconData iconFor(Transaction transaction) {
    final title = transaction.title.toLowerCase();

    if (title.contains('netflix') || title.contains('spotify')) {
      return Icons.movie_outlined;
    }
    if (title.contains('salary') || title.contains('deposit') || title.contains('payment')) {
      return Icons.account_balance_wallet_outlined;
    }
    if (title.contains('coffee') || title.contains('grocery') || title.contains('shop')) {
      return Icons.local_cafe_outlined;
    }
    if (title.contains('bill') || title.contains('electric') || title.contains('water')) {
      return Icons.bolt_outlined;
    }
    if (title.contains('sent to')) {
      return Icons.person_outline_rounded;
    }

    return transaction.isCredit
        ? Icons.arrow_downward_rounded
        : Icons.arrow_upward_rounded;
  }
}
