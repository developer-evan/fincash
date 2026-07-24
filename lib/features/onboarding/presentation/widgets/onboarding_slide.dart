import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_decorations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../data/onboarding_slides.dart';

/// Single onboarding page — icon, title, and description.
class OnboardingSlide extends StatelessWidget {
  const OnboardingSlide({
    super.key,
    required this.data,
  });

  final OnboardingSlideData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Spacer(flex: 2),
        Center(
          child: Container(
            width: 96,
            height: 96,
            decoration: AppDecorations.iconContainer(color: AppColors.surface),
            child: Icon(data.icon, color: AppColors.primary, size: 44),
          ),
        ),
        const SizedBox(height: AppSpacing.huge),
        Text(
          data.title,
          style: AppTextStyles.display.copyWith(fontSize: 36, height: 1.15),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          data.description,
          style: AppTextStyles.bodyMedium.copyWith(fontSize: 16),
        ),
        const Spacer(flex: 3),
      ],
    );
  }
}
