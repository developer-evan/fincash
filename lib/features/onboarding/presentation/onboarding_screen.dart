import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/providers/session_provider.dart';
import '../../../core/router/route_names.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_page_indicator.dart';
import '../data/onboarding_slides.dart';
import 'widgets/onboarding_slide.dart';

/// Three-slide onboarding flow with PageView, skip, and persistent flag.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  bool get _isLastPage => _currentPage == OnboardingSlides.slides.length - 1;

  Future<void> _finish() async {
    await ref.read(appSessionProvider.notifier).setOnboardingSeen(true);
    if (mounted) context.go(RoutePaths.login);
  }

  void _onContinue() {
    if (_isLastPage) {
      _finish();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final slides = OnboardingSlides.slides;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _finish,
                  child: Text(AppStrings.skip),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: slides.length,
                  onPageChanged: (index) => setState(() => _currentPage = index),
                  itemBuilder: (context, index) {
                    return OnboardingSlide(data: slides[index]);
                  },
                ),
              ),
              AppPageIndicator(count: slides.length, activeIndex: _currentPage),
              const SizedBox(height: AppSpacing.xxl),
              AppButton(
                label: _isLastPage ? AppStrings.getStarted : AppStrings.continueLabel,
                trailingIcon: Icons.arrow_forward_rounded,
                onPressed: _onContinue,
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}
