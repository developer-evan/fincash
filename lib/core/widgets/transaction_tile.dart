import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../theme/text_styles.dart';
import '../utils/currency_formatter.dart';
import '../utils/date_formatter.dart';

/// Single row in a transaction list — flat icon, title, date, colored amount.
class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isCredit,
    required this.date,
    this.icon,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final double amount;
  final bool isCredit;
  final DateTime date;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final amountColor = isCredit ? AppColors.income : AppColors.expense;
    final amountText = CurrencyFormatter.format(amount, showSign: true);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.md),
        splashFactory: NoSplash.splashFactory,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.md,
            horizontal: AppSpacing.sm,
          ),
          child: Row(
            children: [
              _TransactionAvatar(icon: icon, isCredit: isCredit),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      DateFormatter.formatTransactionDate(date),
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                amountText,
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                  color: amountColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TransactionAvatar extends StatelessWidget {
  const _TransactionAvatar({
    required this.icon,
    required this.isCredit,
  });

  final IconData? icon;
  final bool isCredit;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isCredit ? AppColors.incomeSurface : AppColors.expenseSurface;
    final iconColor = isCredit ? AppColors.income : AppColors.expense;

    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppSpacing.iconContainerRadius),
        border: Border.all(color: AppColors.border),
      ),
      child: Icon(
        icon ?? (isCredit ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded),
        color: iconColor,
        size: 22,
      ),
    );
  }
}
