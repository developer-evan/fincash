import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_decorations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/providers/wallet_providers.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../domain/entities/transaction.dart';
import '../../../home/presentation/utils/transaction_icon_mapper.dart';
import 'transaction_list.dart';

/// Bottom sheet with full transaction details.
class TransactionDetailSheet extends ConsumerWidget {
  const TransactionDetailSheet({super.key, required this.transaction});

  final Transaction transaction;

  Color _statusColor(TransactionStatus status) {
    return switch (status) {
      TransactionStatus.completed => AppColors.income,
      TransactionStatus.pending => AppColors.warning,
      TransactionStatus.failed => AppColors.expense,
    };
  }

  String _walletName(Map<String, String> walletNames) {
    return walletNames[transaction.walletId] ?? transaction.walletId;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final walletsAsync = ref.watch(walletsProvider);
    final walletNames = walletsAsync.value?.fold<Map<String, String>>(
          {},
          (map, wallet) => map..[wallet.id] = wallet.name,
        ) ??
        {};

    final amountColor =
        transaction.isCredit ? AppColors.income : AppColors.expense;

    return Container(
      margin: const EdgeInsets.only(top: AppSpacing.xxxl),
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppSpacing.cardRadius)),
        border: Border(
          top: BorderSide(color: AppColors.border),
          left: BorderSide(color: AppColors.border),
          right: BorderSide(color: AppColors.border),
        ),
      ),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.62,
        minChildSize: 0.4,
        maxChildSize: 0.85,
        builder: (context, scrollController) {
          return SingleChildScrollView(
            controller: scrollController,
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenPadding,
              AppSpacing.lg,
              AppSpacing.screenPadding,
              AppSpacing.xxxl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.inactive,
                      borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text(
                  AppStrings.transactionDetails,
                  style: AppTextStyles.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xxxl),
                Center(
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: AppDecorations.iconContainer(),
                    child: Icon(
                      TransactionIconMapper.iconFor(transaction),
                      color: amountColor,
                      size: 28,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  transaction.title,
                  style: AppTextStyles.titleLarge,
                  textAlign: TextAlign.center,
                ),
                if (transaction.subtitle.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    transaction.subtitle,
                    style: AppTextStyles.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                Text(
                  formatDetailAmount(transaction),
                  style: AppTextStyles.display.copyWith(
                    color: amountColor,
                    fontSize: 28,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xxxl),
                Container(
                  decoration: AppDecorations.flatCard(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.sm,
                  ),
                  child: Column(
                    children: [
                      DetailRow(
                        label: AppStrings.date,
                        value: formatDetailDate(transaction),
                      ),
                      const Divider(height: 1),
                      DetailRow(
                        label: AppStrings.status,
                        value: _capitalize(transaction.status.name),
                        valueColor: _statusColor(transaction.status),
                      ),
                      const Divider(height: 1),
                      DetailRow(
                        label: AppStrings.wallet,
                        value: _walletName(walletNames),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _capitalize(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }
}
