import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_decorations.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/providers/session_provider.dart';
import '../../../core/router/route_names.dart';
import '../../../core/theme/text_styles.dart';

/// Brand splash — loads session then routes to the correct entry screen.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateWhenReady();
  }

  Future<void> _navigateWhenReady() async {
    await Future<void>.delayed(const Duration(milliseconds: 1800));

    if (!mounted) return;

    final session = await ref.read(appSessionProvider.future);

    if (!mounted) return;

    if (!session.hasSeenOnboarding) {
      context.go(RoutePaths.onboarding);
      return;
    }

    if (session.isLoggedIn) {
      context.go(RoutePaths.home);
      return;
    }

    context.go(RoutePaths.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: AppDecorations.iconContainer(
                  color: AppColors.surface,
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: AppColors.primary,
                  size: 40,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(AppStrings.appName, style: AppTextStyles.display),
              const SizedBox(height: AppSpacing.sm),
              Text(AppStrings.appTagline, style: AppTextStyles.bodyMedium),
              const SizedBox(height: AppSpacing.huge),
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
