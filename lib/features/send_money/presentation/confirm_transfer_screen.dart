import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_decorations.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/transaction_providers.dart';
import '../../../core/providers/wallet_providers.dart';
import '../../../core/router/route_names.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/loading_overlay.dart';
import '../../../core/widgets/state_views.dart';
import '../../../domain/entities/recipient.dart';
import '../../../domain/entities/wallet.dart';
import 'providers/send_money_provider.dart';
import 'widgets/send_money_widgets.dart';

class ConfirmTransferScreen extends ConsumerWidget {
  const ConfirmTransferScreen({super.key});

  Recipient? _findRecipient(List<Recipient> recipients, String? id) {
    if (id == null) return null;
    for (final recipient in recipients) {
      if (recipient.id == id) return recipient;
    }
    return null;
  }

  Wallet? _findWallet(List<Wallet> wallets, String? id) {
    if (id == null) return null;
    for (final wallet in wallets) {
      if (wallet.id == id) return wallet;
    }
    return null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(sendMoneyProvider);
    final recipientsAsync = ref.watch(recipientsProvider);
    final walletsAsync = ref.watch(walletsProvider);

    return LoadingOverlay(
      isLoading: draft.isSubmitting,
      message: 'Sending money...',
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppStrings.reviewTransfer, style: AppTextStyles.titleLarge),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: recipientsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => AppErrorBanner(
                message: error.toString(),
                onRetry: () => ref.invalidate(recipientsProvider),
              ),
              data: (recipients) {
                final recipient = _findRecipient(recipients, draft.recipientId);
                final wallet = _findWallet(walletsAsync.value ?? [], draft.walletId);
                final amount = draft.parsedAmount;

                if (recipient == null || wallet == null || amount == null) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Missing transfer details. Go back and try again.',
                        style: AppTextStyles.bodyMedium,
                      ),
                      const Spacer(),
                      AppButton(
                        label: 'Go Back',
                        onPressed: () => context.pop(),
                      ),
                    ],
                  );
                }

                final symbol = CurrencyFormatter.symbolFor(wallet.currency);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.xxl),
                      decoration: AppDecorations.flatCard(),
                      child: Column(
                        children: [
                          Text(
                            CurrencyFormatter.format(amount, symbol: symbol),
                            style: AppTextStyles.display.copyWith(
                              color: AppColors.expense,
                              fontSize: 32,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xxl),
                          TransferSummaryRow(
                            label: 'To',
                            value: recipient.name,
                          ),
                          const Divider(height: 1),
                          TransferSummaryRow(
                            label: AppStrings.wallet,
                            value: wallet.name,
                          ),
                          if (draft.note.trim().isNotEmpty) ...[
                            const Divider(height: 1),
                            TransferSummaryRow(
                              label: AppStrings.note,
                              value: draft.note.trim(),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const Spacer(),
                    AppButton(
                      label: AppStrings.confirm,
                      onPressed: () => _confirm(context, ref, recipient, wallet),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppButton(
                      label: AppStrings.cancel,
                      variant: AppButtonVariant.outlined,
                      onPressed: () => context.pop(),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _confirm(
    BuildContext context,
    WidgetRef ref,
    Recipient recipient,
    Wallet wallet,
  ) async {
    try {
      await ref.read(sendMoneyProvider.notifier).submit(
            recipient: recipient,
            wallet: wallet,
          );
      if (context.mounted) context.go(RoutePaths.transferSuccess);
    } on AppException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
      }
    }
  }
}
