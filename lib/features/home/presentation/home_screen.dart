import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/route_names.dart';
import '../../../core/providers/transaction_providers.dart';
import '../../../core/providers/wallet_providers.dart';
import '../../auth/presentation/providers/auth_provider.dart';
import 'widgets/balance_overview.dart';
import 'widgets/home_header.dart';
import 'widgets/quick_actions.dart';
import 'widgets/recent_transactions.dart';

/// Main dashboard — balance, quick actions, and recent activity.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(totalBalanceProvider);
    ref.invalidate(recentTransactionsProvider);
    ref.invalidate(transactionsProvider);
    await ref.read(totalBalanceProvider.future);
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature — coming in a future step')),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authAsync = ref.watch(authStateProvider);
    final userName = authAsync.value?.user?.fullName ?? 'there';

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => _refresh(ref),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeHeader(
                  fullName: userName,
                  onNotificationsTap: () =>
                      _showComingSoon(context, AppStrings.notifications),
                ),
                const SizedBox(height: AppSpacing.xxl),
                const BalanceOverview(),
                const SizedBox(height: AppSpacing.xxl),
                QuickActions(
                  onSend: () => context.push(RoutePaths.sendMoney),
                  onReceive: () => context.push(RoutePaths.receiveMoney),
                  onTopUp: () => _showComingSoon(context, AppStrings.topUp),
                  onMore: () => _showComingSoon(context, AppStrings.more),
                ),
                const SizedBox(height: AppSpacing.xxxl),
                const RecentTransactions(),
                const SizedBox(height: AppSpacing.xxxl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
