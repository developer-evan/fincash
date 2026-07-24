import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_decorations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../domain/entities/user.dart';
import 'account_detail_row.dart';

/// Card showing the logged-in user's receive details.
class AccountDetailsCard extends StatelessWidget {
  const AccountDetailsCard({super.key, required this.user});

  final User user;

  String get _copyAllText => '''
${AppStrings.fullName}: ${user.fullName}
${AppStrings.accountNumber}: ${user.accountNumber}
${AppStrings.phone}: ${user.phone}
${AppStrings.email}: ${user.email}
'''.trim();

  Future<void> _copyAll(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: _copyAllText));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.allDetailsCopied)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: AppDecorations.flatCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(AppStrings.accountDetails, style: AppTextStyles.titleMedium),
          const Divider(height: AppSpacing.xxl),
          AccountDetailRow(
            label: AppStrings.fullName,
            value: user.fullName,
          ),
          const Divider(height: 1),
          AccountDetailRow(
            label: AppStrings.accountNumber,
            value: user.accountNumber,
            copyable: true,
          ),
          const Divider(height: 1),
          AccountDetailRow(
            label: AppStrings.phone,
            value: user.phone,
            copyable: true,
          ),
          const Divider(height: 1),
          AccountDetailRow(
            label: AppStrings.email,
            value: user.email,
            copyable: true,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppButton(
            label: AppStrings.copyAllDetails,
            variant: AppButtonVariant.outlined,
            icon: Icons.copy_all_rounded,
            onPressed: () => _copyAll(context),
          ),
        ],
      ),
    );
  }
}
