import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/greeting_formatter.dart';

/// Home app bar area — greeting and notification icon.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.fullName,
    this.onNotificationsTap,
  });

  final String fullName;
  final VoidCallback? onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    final firstName = GreetingFormatter.firstNameFromFullName(fullName);
    final greeting = GreetingFormatter.greeting(firstName: firstName);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(greeting, style: AppTextStyles.titleLarge),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Here\'s your financial overview',
                style: AppTextStyles.bodyMedium,
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: onNotificationsTap,
          icon: const Icon(Icons.notifications_none_rounded),
          color: AppColors.textPrimary,
        ),
      ],
    );
  }
}
