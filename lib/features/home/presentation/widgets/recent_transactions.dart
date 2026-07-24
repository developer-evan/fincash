import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_decorations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/providers/transaction_providers.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/transaction_tile.dart';
import '../utils/transaction_icon_mapper.dart';

/// Last five transactions with see-all link.
class RecentTransactions extends ConsumerWidget {
  const RecentTransactions({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionsAsync = ref.watch(recentTransactionsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: AppStrings.recentTransactions,
          actionLabel: AppStrings.seeAll,
          onAction: () => context.go(RoutePaths.transactions),
        ),
        const SizedBox(height: AppSpacing.md),
        transactionsAsync.when(
          loading: () => const AppLoadingPlaceholder(height: 200),
          error: (error, _) => AppErrorBanner(
            message: error.toString(),
            onRetry: () => ref.invalidate(recentTransactionsProvider),
          ),
          data: (transactions) {
            if (transactions.isEmpty) {
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.xxl),
                decoration: AppDecorations.flatCard(),
                child: Text(
                  AppStrings.noTransactions,
                  style: Theme.of(context).textTheme.bodyMedium,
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
                      onTap: () => context.go(RoutePaths.transactions),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
