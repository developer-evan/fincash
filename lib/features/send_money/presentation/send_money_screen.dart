import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_decorations.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/providers/transaction_providers.dart';
import '../../../core/providers/wallet_providers.dart';
import '../../../core/router/route_names.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/state_views.dart';
import '../../../domain/entities/wallet.dart';
import 'providers/send_money_provider.dart';
import 'widgets/send_money_widgets.dart';

class SendMoneyScreen extends ConsumerStatefulWidget {
  const SendMoneyScreen({super.key});

  @override
  ConsumerState<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends ConsumerState<SendMoneyScreen> {
  final _searchController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _syncControllers(SendMoneyState draft) {
    if (_amountController.text != draft.amount) {
      _amountController.text = draft.amount;
    }
    if (_noteController.text != draft.note) {
      _noteController.text = draft.note;
    }
  }

  Wallet? _findWallet(List<Wallet> wallets, String? walletId) {
    if (walletId == null) return null;
    for (final wallet in wallets) {
      if (wallet.id == walletId) return wallet;
    }
    return null;
  }

  void _continueToConfirm(List<Wallet> wallets) {
    final draft = ref.read(sendMoneyProvider);
    final wallet = _findWallet(wallets, draft.walletId);

    if (draft.recipientId == null) {
      _showError('Select a recipient');
      return;
    }

    if (wallet == null) {
      _showError('Select a wallet');
      return;
    }

    final error = ref.read(sendMoneyProvider.notifier).validateForConfirm(wallet: wallet);
    if (error != null) {
      _showError(error);
      return;
    }

    context.push(RoutePaths.confirmTransfer);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(sendMoneyProvider);
    final recipientsAsync = ref.watch(recipientsProvider);
    final walletsAsync = ref.watch(walletsProvider);

    walletsAsync.whenData((wallets) {
      ref.read(sendMoneyProvider.notifier).initDefaultWallet(wallets);
    });

    _syncControllers(draft);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.sendMoney, style: AppTextStyles.titleLarge),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(AppStrings.selectRecipient, style: AppTextStyles.titleMedium),
              const SizedBox(height: AppSpacing.lg),
              TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _searchQuery = value.trim().toLowerCase()),
                decoration: InputDecoration(
                  hintText: AppStrings.searchRecipients,
                  prefixIcon: const Icon(Icons.search_rounded),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              recipientsAsync.when(
                loading: () => const AppLoadingPlaceholder(height: 200),
                error: (error, _) => AppErrorBanner(
                  message: error.toString(),
                  onRetry: () => ref.invalidate(recipientsProvider),
                ),
                data: (recipients) {
                  final filtered = recipients.where((recipient) {
                    if (_searchQuery.isEmpty) return true;
                    return recipient.name.toLowerCase().contains(_searchQuery) ||
                        recipient.accountOrPhone.toLowerCase().contains(_searchQuery);
                  }).toList();

                  return Container(
                    decoration: AppDecorations.flatCard(),
                    child: Column(
                      children: [
                        for (var i = 0; i < filtered.length; i++) ...[
                          if (i > 0) const Divider(height: 1),
                          RecipientTile(
                            recipient: filtered[i],
                            isSelected: draft.recipientId == filtered[i].id,
                            onTap: () => ref
                                .read(sendMoneyProvider.notifier)
                                .selectRecipient(filtered[i].id),
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
              if (draft.recipientId != null) ...[
                const SizedBox(height: AppSpacing.xxxl),
                Text(AppStrings.payFrom, style: AppTextStyles.titleMedium),
                const SizedBox(height: AppSpacing.lg),
                walletsAsync.when(
                  loading: () => const AppLoadingPlaceholder(height: 44),
                  error: (error, _) => AppErrorBanner(
                    message: error.toString(),
                    onRetry: () => ref.invalidate(walletsProvider),
                  ),
                  data: (wallets) => WalletSelector(
                    wallets: wallets,
                    selectedWalletId: draft.walletId,
                    onSelected: ref.read(sendMoneyProvider.notifier).selectWallet,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                AppTextField(
                  label: AppStrings.amount,
                  controller: _amountController,
                  hint: '0.00',
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: Validators.amount,
                  onChanged: ref.read(sendMoneyProvider.notifier).setAmount,
                  prefixIcon: const Icon(Icons.attach_money_rounded),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: AppStrings.note,
                  controller: _noteController,
                  hint: 'What is this for?',
                  onChanged: ref.read(sendMoneyProvider.notifier).setNote,
                ),
                const SizedBox(height: AppSpacing.xxxl),
                walletsAsync.maybeWhen(
                  data: (wallets) => AppButton(
                    label: AppStrings.continueLabel,
                    trailingIcon: Icons.arrow_forward_rounded,
                    onPressed: () => _continueToConfirm(wallets),
                  ),
                  orElse: () => AppButton(
                    label: AppStrings.continueLabel,
                    trailingIcon: Icons.arrow_forward_rounded,
                    onPressed: null,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
