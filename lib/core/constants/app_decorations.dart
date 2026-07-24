import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_spacing.dart';

/// Shared flat decorations — no gradients, no shadows.
abstract final class AppDecorations {
  static BoxDecoration flatCard({Color? color}) {
    return BoxDecoration(
      color: color ?? AppColors.surface,
      borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
      border: Border.all(color: AppColors.border),
    );
  }

  static BoxDecoration iconContainer({Color? color}) {
    return BoxDecoration(
      color: color ?? AppColors.surfaceVariant,
      borderRadius: BorderRadius.circular(AppSpacing.iconContainerRadius),
      border: Border.all(color: AppColors.border),
    );
  }

  static BorderRadius get pillBorderRadius =>
      BorderRadius.circular(AppSpacing.pillRadius);
}
