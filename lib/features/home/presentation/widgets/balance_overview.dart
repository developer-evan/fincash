import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/wallet_providers.dart';
import '../../../../core/widgets/balance_card.dart';
import '../../../../core/widgets/state_views.dart';

/// Loads total balance and renders [BalanceCard].
class BalanceOverview extends ConsumerWidget {
  const BalanceOverview({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final balanceAsync = ref.watch(totalBalanceProvider);

    return balanceAsync.when(
      loading: () => const AppLoadingPlaceholder(),
      error: (error, _) => AppErrorBanner(
        message: error.toString(),
        onRetry: () => ref.invalidate(totalBalanceProvider),
      ),
      data: (balance) => BalanceCard(balance: balance),
    );
  }
}
