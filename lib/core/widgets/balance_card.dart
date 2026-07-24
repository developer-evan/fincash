import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_decorations.dart';
import '../constants/app_spacing.dart';
import '../constants/app_strings.dart';
import '../theme/text_styles.dart';
import '../utils/currency_formatter.dart';

/// Flat surface card showing total balance with hide/show toggle.
class BalanceCard extends StatefulWidget {
  const BalanceCard({
    super.key,
    required this.balance,
    this.currencySymbol = r'$',
    this.label = AppStrings.totalBalance,
  });

  final double balance;
  final String currencySymbol;
  final String label;

  @override
  State<BalanceCard> createState() => _BalanceCardState();
}

class _BalanceCardState extends State<BalanceCard> {
  bool _isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xxl),
      decoration: AppDecorations.flatCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.label, style: AppTextStyles.label),
              IconButton(
                onPressed: () => setState(() => _isVisible = !_isVisible),
                icon: Icon(
                  _isVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                tooltip: _isVisible ? AppStrings.hideBalance : AppStrings.showBalance,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            _isVisible
                ? CurrencyFormatter.format(widget.balance, symbol: widget.currencySymbol)
                : '${widget.currencySymbol}••••••',
            style: AppTextStyles.display.copyWith(
              color: AppColors.primary,
              letterSpacing: _isVisible ? -0.5 : 4,
            ),
          ),
        ],
      ),
    );
  }
}
