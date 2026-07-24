import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_colors.dart';
import '../constants/app_decorations.dart';
import '../constants/app_spacing.dart';
import '../constants/app_strings.dart';
import '../providers/repository_providers.dart';
import '../providers/transaction_providers.dart';
import '../providers/wallet_providers.dart';
import '../theme/text_styles.dart';
import '../utils/currency_formatter.dart';
import '../utils/validators.dart';
import '../widgets/app_button.dart';
import '../widgets/app_text_field.dart';
import '../widgets/balance_card.dart';
import '../widgets/app_page_indicator.dart';
import '../widgets/loading_overlay.dart';
import '../widgets/transaction_tile.dart';
import '../../domain/entities/wallet.dart';
import '../../domain/entities/transaction.dart';
import '../../features/wallet/presentation/utils/wallet_icon_mapper.dart';

/// Preview screen wired to dummy repositories (Step 2).
class ComponentShowcaseScreen extends ConsumerStatefulWidget {
  const ComponentShowcaseScreen({super.key});

  @override
  ConsumerState<ComponentShowcaseScreen> createState() =>
      _ComponentShowcaseScreenState();
}

class _ComponentShowcaseScreenState extends ConsumerState<ComponentShowcaseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isSending = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _testSendMoney() async {
    setState(() => _isSending = true);
    try {
      final repo = ref.read(transactionRepositoryProvider);
      await repo.sendMoney(
        walletId: 'wallet_main',
        recipientId: 'recipient_1',
        amount: 10,
        note: 'Test transfer from showcase',
      );
      ref.invalidate(walletsProvider);
      ref.invalidate(transactionsProvider);
      ref.invalidate(totalBalanceProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Sent \$10 to Sarah Miller (dummy data updated)')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalBalanceAsync = ref.watch(totalBalanceProvider);
    final walletsAsync = ref.watch(walletsProvider);
    final transactionsAsync = ref.watch(transactionsProvider);

    return LoadingOverlay(
      isLoading: _isSending,
      message: 'Sending money...',
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppStrings.appName, style: AppTextStyles.titleLarge),
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(walletsProvider);
            ref.invalidate(transactionsProvider);
            ref.invalidate(totalBalanceProvider);
            await ref.read(totalBalanceProvider.future);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Design System + Dummy Data',
                    style: AppTextStyles.display.copyWith(fontSize: 28),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Live data from in-memory repositories (Step 2)',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),

                  // Balance from repository
                  totalBalanceAsync.when(
                    loading: () => const _ShimmerCard(),
                    error: (e, _) => _ErrorBox(
                      message: e.toString(),
                      onRetry: () => ref.invalidate(totalBalanceProvider),
                    ),
                    data: (balance) => BalanceCard(balance: balance),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Wallets list
                  _SectionTitle('Wallets'),
                  walletsAsync.when(
                    loading: () => const _ShimmerCard(height: 80),
                    error: (e, _) => _ErrorBox(
                      message: e.toString(),
                      onRetry: () => ref.invalidate(walletsProvider),
                    ),
                    data: (wallets) => _WalletList(wallets: wallets),
                  ),
                  const SizedBox(height: AppSpacing.xxl),

                  AppButton(
                    label: 'Test Send \$10 (updates dummy data)',
                    icon: Icons.send_rounded,
                    onPressed: _testSendMoney,
                  ),
                  const SizedBox(height: AppSpacing.xxl),

                  AppButton(
                    label: AppStrings.continueLabel,
                    trailingIcon: Icons.arrow_forward_rounded,
                    onPressed: () {},
                  ),
                  const SizedBox(height: AppSpacing.md),
                  const AppPageIndicator(count: 3, activeIndex: 0),
                  const SizedBox(height: AppSpacing.xxl),

                  // Buttons
                  _SectionTitle('Buttons'),
                  AppButton(
                    label: AppStrings.send,
                    icon: Icons.send_rounded,
                    onPressed: () {},
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppButton(
                    label: AppStrings.receive,
                    variant: AppButtonVariant.secondary,
                    icon: Icons.call_received_rounded,
                    onPressed: () {},
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppButton(
                    label: AppStrings.cancel,
                    variant: AppButtonVariant.outlined,
                    onPressed: () {},
                  ),
                  const SizedBox(height: AppSpacing.xxl),

                  // Text fields
                  _SectionTitle('Inputs'),
                  AppTextField(
                    label: AppStrings.email,
                    controller: _emailController,
                    hint: 'demo@fincash.com',
                    keyboardType: TextInputType.emailAddress,
                    validator: Validators.email,
                    prefixIcon: const Icon(Icons.email_outlined),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppPasswordField(
                    label: AppStrings.password,
                    validator: Validators.password,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppButton(
                    label: 'Validate Form',
                    onPressed: () => _formKey.currentState?.validate(),
                  ),
                  const SizedBox(height: AppSpacing.xxl),

                  // Transactions from repository
                  _SectionTitle(AppStrings.recentTransactions),
                  transactionsAsync.when(
                    loading: () => const _ShimmerCard(height: 200),
                    error: (e, _) => _ErrorBox(
                      message: e.toString(),
                      onRetry: () => ref.invalidate(transactionsProvider),
                    ),
                    data: (transactions) => _TransactionList(
                      transactions: transactions.take(5).toList(),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxxl),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WalletList extends StatelessWidget {
  const _WalletList({required this.wallets});

  final List<Wallet> wallets;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppDecorations.flatCard(),
      child: Column(
        children: [
          for (var i = 0; i < wallets.length; i++) ...[
            if (i > 0) const Divider(height: 1),
            ListTile(
              leading: Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: AppDecorations.iconContainer(),
                child: Icon(
                  WalletIconMapper.iconFor(wallets[i]),
                  color: AppColors.primary,
                  size: 22,
                ),
              ),
              title: Text(
                wallets[i].name,
                style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textPrimary),
              ),
              trailing: Text(
                CurrencyFormatter.format(wallets[i].balance),
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _TransactionList extends StatelessWidget {
  const _TransactionList({required this.transactions});

  final List<Transaction> transactions;

  @override
  Widget build(BuildContext context) {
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
              onTap: () {},
            ),
          ],
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Text(title, style: AppTextStyles.titleMedium),
    );
  }
}

class _ShimmerCard extends StatelessWidget {
  const _ShimmerCard({this.height = 120});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: AppDecorations.flatCard(color: AppColors.surfaceVariant),
      alignment: Alignment.center,
      child: const SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    );
  }
}

class _ErrorBox extends StatelessWidget {
  const _ErrorBox({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: AppDecorations.flatCard(color: AppColors.expenseSurface),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message,
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.expense),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
