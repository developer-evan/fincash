import 'dart:math';

import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_decorations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/text_styles.dart';

/// Decorative QR-style placeholder — not scannable, for UI preview only.
class QrPlaceholder extends StatelessWidget {
  const QrPlaceholder({
    super.key,
    required this.accountNumber,
  });

  final String accountNumber;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 220,
          height: 220,
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: AppDecorations.flatCard(color: AppColors.background),
          child: CustomPaint(
            painter: _QrPatternPainter(seed: accountNumber.hashCode),
            child: Center(
              child: Container(
                width: 44,
                height: 44,
                decoration: AppDecorations.iconContainer(color: AppColors.surface),
                child: const Icon(
                  Icons.qr_code_2_rounded,
                  color: AppColors.primary,
                  size: 28,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          AppStrings.qrPlaceholderHint,
          style: AppTextStyles.caption,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _QrPatternPainter extends CustomPainter {
  _QrPatternPainter({required this.seed});

  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(seed);
    const moduleCount = 21;
    final moduleSize = size.width / moduleCount;

    final fillPaint = Paint()..color = AppColors.textPrimary.withValues(alpha: 0.85);
    final cornerPaint = Paint()..color = AppColors.primary;

    void drawFinder(int startX, int startY) {
      for (var y = 0; y < 7; y++) {
        for (var x = 0; x < 7; x++) {
          final isBorder = x == 0 || x == 6 || y == 0 || y == 6;
          final isCenter = x >= 2 && x <= 4 && y >= 2 && y <= 4;
          if (isBorder || isCenter) {
            canvas.drawRect(
              Rect.fromLTWH(
                (startX + x) * moduleSize,
                (startY + y) * moduleSize,
                moduleSize,
                moduleSize,
              ),
              cornerPaint,
            );
          }
        }
      }
    }

    drawFinder(0, 0);
    drawFinder(moduleCount - 7, 0);
    drawFinder(0, moduleCount - 7);

    for (var y = 0; y < moduleCount; y++) {
      for (var x = 0; x < moduleCount; x++) {
        final inTopLeft = x < 8 && y < 8;
        final inTopRight = x >= moduleCount - 8 && y < 8;
        final inBottomLeft = x < 8 && y >= moduleCount - 8;
        if (inTopLeft || inTopRight || inBottomLeft) continue;

        if (random.nextDouble() > 0.55) {
          canvas.drawRect(
            Rect.fromLTWH(x * moduleSize, y * moduleSize, moduleSize, moduleSize),
            fillPaint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _QrPatternPainter oldDelegate) {
    return oldDelegate.seed != seed;
  }
}
