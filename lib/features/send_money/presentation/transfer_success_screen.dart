import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_decorations.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/route_names.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/widgets/app_button.dart';
import 'providers/send_money_provider.dart';

class TransferSuccessScreen extends ConsumerWidget {
  const TransferSuccessScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(sendMoneyProvider);
    final transaction = draft.completedTransaction;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          child: Column(
            children: [
              const Spacer(flex: 2),
              Container(
                width: 96,
                height: 96,
                decoration: AppDecorations.iconContainer(color: AppColors.incomeSurface),
                child: const Icon(
                  Icons.check_rounded,
                  color: AppColors.primary,
                  size: 48,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                AppStrings.transferSuccess,
                style: AppTextStyles.display.copyWith(fontSize: 28),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                AppStrings.transferSuccessMessage,
                style: AppTextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ),
              if (transaction != null) ...[
                const SizedBox(height: AppSpacing.lg),
                Text(
                  CurrencyFormatter.format(transaction.amount, showSign: true),
                  style: AppTextStyles.titleLarge.copyWith(color: AppColors.expense),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(transaction.title, style: AppTextStyles.bodyMedium),
              ],
              const Spacer(flex: 3),
              AppButton(
                label: AppStrings.done,
                onPressed: () {
                  ref.read(sendMoneyProvider.notifier).reset();
                  context.go(RoutePaths.home);
                },
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}
