import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';

/// Static content for each onboarding slide.
class OnboardingSlideData {
  const OnboardingSlideData({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

abstract final class OnboardingSlides {
  static const List<OnboardingSlideData> slides = [
    OnboardingSlideData(
      icon: Icons.auto_awesome_rounded,
      title: AppStrings.onboardingTitle1,
      description: AppStrings.onboardingDesc1,
    ),
    OnboardingSlideData(
      icon: Icons.swap_horiz_rounded,
      title: AppStrings.onboardingTitle2,
      description: AppStrings.onboardingDesc2,
    ),
    OnboardingSlideData(
      icon: Icons.insights_rounded,
      title: AppStrings.onboardingTitle3,
      description: AppStrings.onboardingDesc3,
    ),
  ];
}
