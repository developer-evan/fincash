import 'package:flutter_test/flutter_test.dart';

import 'package:fincash/core/constants/app_strings.dart';
import 'package:fincash/domain/entities/transaction.dart';
import 'package:fincash/features/transactions/presentation/utils/transaction_grouper.dart';

void main() {
  group('TransactionGrouper', () {
    test('groups transactions into today, yesterday, and earlier', () {
      final now = DateTime.now();
      final transactions = [
        Transaction(
          id: '1',
          title: 'Today txn',
          subtitle: '',
          amount: 10,
          type: TransactionType.debit,
          date: now,
          walletId: 'wallet_main',
          status: TransactionStatus.completed,
        ),
        Transaction(
          id: '2',
          title: 'Yesterday txn',
          subtitle: '',
          amount: 20,
          type: TransactionType.credit,
          date: now.subtract(const Duration(days: 1)),
          walletId: 'wallet_main',
          status: TransactionStatus.completed,
        ),
        Transaction(
          id: '3',
          title: 'Older txn',
          subtitle: '',
          amount: 30,
          type: TransactionType.debit,
          date: now.subtract(const Duration(days: 5)),
          walletId: 'wallet_main',
          status: TransactionStatus.completed,
        ),
      ];

      final groups = TransactionGrouper.group(transactions);

      expect(groups.length, 3);
      expect(groups[0].label, AppStrings.today);
      expect(groups[1].label, AppStrings.yesterday);
      expect(groups[2].label, AppStrings.earlier);
      expect(groups[0].transactions.length, 1);
      expect(groups[2].transactions.length, 1);
    });

    test('returns empty list for no transactions', () {
      expect(TransactionGrouper.group([]), isEmpty);
    });
  });
}
