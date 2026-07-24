import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_decorations.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/widgets/state_views.dart';
import '../../auth/presentation/providers/auth_provider.dart';
import 'widgets/account_details_card.dart';
import 'widgets/qr_placeholder.dart';

/// Shows account details and a QR placeholder so others can pay the user.
class ReceiveMoneyScreen extends ConsumerWidget {
  const ReceiveMoneyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authAsync = ref.watch(authStateProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.receiveMoney, style: AppTextStyles.titleLarge),
      ),
      body: SafeArea(
        child: authAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => AppErrorBanner(
            message: 'Failed to load account details',
            onRetry: () => ref.invalidate(authStateProvider),
          ),
          data: (authState) {
            final user = authState.user;
            if (user == null) {
              return const Center(
                child: Text('Please log in to receive money'),
              );
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    AppStrings.receiveMoneySubtitle,
                    style: AppTextStyles.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xxxl),
                  Center(
                    child: Column(
                      children: [
                        Container(
                          width: 72,
                          height: 72,
                          decoration: AppDecorations.iconContainer(),
                          child: const Icon(
                            Icons.person_rounded,
                            size: 36,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(user.fullName, style: AppTextStyles.titleLarge),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          user.accountNumber,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxxl),
                  Center(child: QrPlaceholder(accountNumber: user.accountNumber)),
                  const SizedBox(height: AppSpacing.xxxl),
                  AccountDetailsCard(user: user),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
