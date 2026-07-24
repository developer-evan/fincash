import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_decorations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/transaction_tile.dart';
import '../../../../domain/entities/transaction.dart';
import '../../../home/presentation/utils/transaction_icon_mapper.dart';
import '../utils/transaction_grouper.dart';
import 'transaction_detail_sheet.dart';

/// Grouped transaction list with section headers.
class TransactionList extends StatelessWidget {
  const TransactionList({
    super.key,
    required this.transactions,
  });

  final List<Transaction> transactions;

  void _openDetail(BuildContext context, Transaction transaction) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => TransactionDetailSheet(transaction: transaction),
    );
  }

  @override
  Widget build(BuildContext context) {
    final groups = TransactionGrouper.group(transactions);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final group in groups) ...[
          Padding(
            padding: const EdgeInsets.only(
              bottom: AppSpacing.md,
              top: AppSpacing.sm,
            ),
            child: Text(
              group.label,
              style: AppTextStyles.label.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            decoration: AppDecorations.flatCard(),
            margin: const EdgeInsets.only(bottom: AppSpacing.xxl),
            child: Column(
              children: [
                for (var i = 0; i < group.transactions.length; i++) ...[
                  if (i > 0) const Divider(height: 1, indent: 68),
                  TransactionTile(
                    title: group.transactions[i].title,
                    subtitle: group.transactions[i].subtitle,
                    amount: group.transactions[i].amount,
                    isCredit: group.transactions[i].isCredit,
                    date: group.transactions[i].date,
                    icon: TransactionIconMapper.iconFor(group.transactions[i]),
                    onTap: () => _openDetail(context, group.transactions[i]),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Label + value row used in transaction detail sheet.
class DetailRow extends StatelessWidget {
  const DetailRow({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.bodyMedium),
          Flexible(
            child: Text(
              value,
              style: AppTextStyles.bodyLarge.copyWith(
                fontWeight: FontWeight.w600,
                color: valueColor ?? AppColors.textPrimary,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}

/// Formatted amount for detail header.
String formatDetailAmount(Transaction transaction) {
  return CurrencyFormatter.format(
    transaction.amount,
    showSign: true,
  );
}

/// Formatted date for detail view.
String formatDetailDate(Transaction transaction) {
  return DateFormatter.formatDetail(transaction.date);
}
