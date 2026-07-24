import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/providers/transaction_providers.dart';
import '../../../core/providers/wallet_providers.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/widgets/state_views.dart';
import '../../home/presentation/widgets/balance_overview.dart';
import 'widgets/wallet_list.dart';

/// Lists all wallets with balances and detail bottom sheet.
class WalletScreen extends ConsumerWidget {
  const WalletScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(walletsProvider);
    ref.invalidate(totalBalanceProvider);
    ref.invalidate(transactionsProvider);
    await ref.read(walletsProvider.future);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.myWallets, style: AppTextStyles.titleLarge),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => _refresh(ref),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const BalanceOverview(),
                const SizedBox(height: AppSpacing.xxxl),
                SectionHeader(title: AppStrings.yourWallets),
                const SizedBox(height: AppSpacing.lg),
                const WalletList(),
                const SizedBox(height: AppSpacing.xxxl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
