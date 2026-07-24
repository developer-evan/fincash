import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/forgot_password_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/shell/presentation/main_shell.dart';
import '../../features/receive_money/presentation/receive_money_screen.dart';
import '../../features/send_money/presentation/confirm_transfer_screen.dart';
import '../../features/send_money/presentation/send_money_screen.dart';
import '../../features/send_money/presentation/transfer_success_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';
import '../../features/transactions/presentation/transactions_screen.dart';
import '../../features/wallet/presentation/wallet_screen.dart';
import '../providers/session_provider.dart';
import 'route_names.dart';
import 'router_refresh_notifier.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = ref.watch(routerRefreshNotifierProvider);

  return GoRouter(
    initialLocation: RoutePaths.splash,
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final session = ref.read(appSessionProvider);
      final location = state.matchedLocation;

      // Wait until session is loaded before enforcing guards.
      if (session.isLoading) return null;

      final appSession = session.value ??
          const AppSession(isLoggedIn: false, hasSeenOnboarding: false);

      final isSplash = location == RoutePaths.splash;
      final isOnboarding = location == RoutePaths.onboarding;
      final isAuthRoute = _authRoutes.contains(location);

      if (isSplash || isOnboarding) return null;

      if (!appSession.isLoggedIn && !_publicRoutes.contains(location)) {
        return RoutePaths.login;
      }

      if (appSession.isLoggedIn && isAuthRoute) {
        return RoutePaths.home;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        name: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePaths.onboarding,
        name: RouteNames.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: RoutePaths.login,
        name: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.register,
        name: RouteNames.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: RoutePaths.forgotPassword,
        name: RouteNames.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: RoutePaths.sendMoney,
        name: RouteNames.sendMoney,
        builder: (context, state) => const SendMoneyScreen(),
        routes: [
          GoRoute(
            path: 'confirm',
            name: RouteNames.confirmTransfer,
            builder: (context, state) => const ConfirmTransferScreen(),
          ),
          GoRoute(
            path: 'success',
            name: RouteNames.transferSuccess,
            builder: (context, state) => const TransferSuccessScreen(),
          ),
        ],
      ),
      GoRoute(
        path: RoutePaths.receiveMoney,
        name: RouteNames.receiveMoney,
        builder: (context, state) => const ReceiveMoneyScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.home,
                name: RouteNames.home,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: HomeScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.wallet,
                name: RouteNames.wallet,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: WalletScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.transactions,
                name: RouteNames.transactions,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: TransactionsScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.profile,
                name: RouteNames.profile,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: ProfileScreen(),
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

const _publicRoutes = {
  RoutePaths.splash,
  RoutePaths.onboarding,
  RoutePaths.login,
  RoutePaths.register,
  RoutePaths.forgotPassword,
};

const _authRoutes = {
  RoutePaths.login,
  RoutePaths.register,
  RoutePaths.forgotPassword,
};
