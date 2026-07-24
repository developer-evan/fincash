import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_decorations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/providers/wallet_providers.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/transaction_tile.dart';
import '../../../../domain/entities/wallet.dart';
import '../../../home/presentation/utils/transaction_icon_mapper.dart';
import '../utils/wallet_icon_mapper.dart';

/// Bottom sheet showing wallet balance and recent activity.
class WalletDetailSheet extends ConsumerWidget {
  const WalletDetailSheet({super.key, required this.wallet});

  final Wallet wallet;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activityAsync = ref.watch(walletTransactionsProvider(wallet.id));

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
        initialChildSize: 0.72,
        minChildSize: 0.45,
        maxChildSize: 0.92,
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
                WalletDetailHeader(wallet: wallet),
                const SizedBox(height: AppSpacing.xxxl),
                Text(AppStrings.walletActivity, style: AppTextStyles.titleMedium),
                const SizedBox(height: AppSpacing.lg),
                activityAsync.when(
                  loading: () => const AppLoadingPlaceholder(height: 160),
                  error: (error, _) => AppErrorBanner(
                    message: error.toString(),
                    onRetry: () =>
                        ref.invalidate(walletTransactionsProvider(wallet.id)),
                  ),
                  data: (transactions) {
                    if (transactions.isEmpty) {
                      return Container(
                        padding: const EdgeInsets.all(AppSpacing.xxl),
                        decoration: AppDecorations.flatCard(),
                        child: Text(
                          AppStrings.noWalletActivity,
                          style: AppTextStyles.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                      );
                    }

                    return Container(
                      decoration: AppDecorations.flatCard(),
                      child: Column(
                        children: [
                          for (var i = 0; i < transactions.length; i++) ...[
                            if (i > 0) const Divider(height: 1, indent: 68),
                            TransactionTile(
                              title: transactions[i].title,
                              subtitle: transactions[i].subtitle,
                              amount: transactions[i].amount,
                              isCredit: transactions[i].isCredit,
                              date: transactions[i].date,
                              icon: TransactionIconMapper.iconFor(transactions[i]),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class WalletDetailHeader extends StatelessWidget {
  const WalletDetailHeader({super.key, required this.wallet});

  final Wallet wallet;

  @override
  Widget build(BuildContext context) {
    final symbol = CurrencyFormatter.symbolFor(wallet.currency);

    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          alignment: Alignment.center,
          decoration: AppDecorations.iconContainer(),
          child: Icon(
            WalletIconMapper.iconFor(wallet),
            color: AppColors.primary,
            size: 32,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(wallet.name, style: AppTextStyles.titleLarge),
        const SizedBox(height: AppSpacing.xs),
        Text(wallet.currency, style: AppTextStyles.bodyMedium),
        const SizedBox(height: AppSpacing.xxl),
        Text(AppStrings.availableBalance, style: AppTextStyles.label),
        const SizedBox(height: AppSpacing.sm),
        Text(
          CurrencyFormatter.format(wallet.balance, symbol: symbol),
          style: AppTextStyles.display.copyWith(color: Theme.of(context).colorScheme.primary),
        ),
      ],
    );
  }
}
