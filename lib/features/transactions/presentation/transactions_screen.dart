import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_decorations.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/providers/transaction_providers.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/widgets/state_views.dart';
import 'providers/transaction_ui_providers.dart';
import 'widgets/transaction_filter_tabs.dart';
import 'widgets/transaction_list.dart';

/// Full transaction history with filters and grouped list.
class TransactionsScreen extends ConsumerWidget {
  const TransactionsScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(transactionsProvider);
    ref.invalidate(activityTransactionsProvider);
    await ref.read(transactionsProvider.future);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionsAsync = ref.watch(activityTransactionsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.activity, style: AppTextStyles.titleLarge),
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
                const TransactionFilterTabs(),
                const SizedBox(height: AppSpacing.xxl),
                transactionsAsync.when(
                  loading: () => const AppLoadingPlaceholder(height: 320),
                  error: (error, _) => AppErrorBanner(
                    message: error.toString(),
                    onRetry: () {
                      ref.invalidate(activityTransactionsProvider);
                      ref.invalidate(transactionsProvider);
                    },
                  ),
                  data: (transactions) {
                    if (transactions.isEmpty) {
                      return Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppSpacing.xxxl),
                        decoration: AppDecorations.flatCard(),
                        child: Text(
                          AppStrings.noTransactions,
                          style: AppTextStyles.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                      );
                    }

                    return TransactionList(transactions: transactions);
                  },
                ),
                const SizedBox(height: AppSpacing.xxxl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
