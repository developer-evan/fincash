import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../models/transaction_filter.dart';
import '../providers/transaction_ui_providers.dart';

/// Flat segmented filter — All / Income / Expense.
class TransactionFilterTabs extends ConsumerWidget {
  const TransactionFilterTabs({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(transactionFilterProvider);

    return Row(
      children: TransactionFilter.values.map((filter) {
        final isSelected = filter == selected;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: filter != TransactionFilter.expense ? AppSpacing.sm : 0,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => ref.read(transactionFilterProvider.notifier).state = filter,
                borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
                splashFactory: NoSplash.splashFactory,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.border,
                    ),
                  ),
                  child: Text(
                    filter.label,
                    style: AppTextStyles.label.copyWith(
                      color: isSelected ? AppColors.textOnPrimary : AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
