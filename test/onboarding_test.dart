import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fincash/core/providers/session_provider.dart';
import 'package:fincash/core/router/route_names.dart';
import 'package:fincash/core/services/session_service.dart';
import 'package:fincash/features/onboarding/presentation/onboarding_screen.dart';

Widget _buildTestApp() {
  final router = GoRouter(
    initialLocation: RoutePaths.onboarding,
    routes: [
      GoRoute(
        path: RoutePaths.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: RoutePaths.login,
        builder: (context, state) => const Scaffold(body: Text('Login Page')),
      ),
    ],
  );

  return ProviderScope(
    overrides: [
      sessionServiceProvider.overrideWithValue(SessionService()),
    ],
    child: MaterialApp.router(routerConfig: router),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('onboarding shows three slides and skip marks onboarding seen', (tester) async {
    await tester.pumpWidget(_buildTestApp());
    await tester.pumpAndSettle();

    expect(find.text('Banking,\nreimagined'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Login Page'), findsOneWidget);

    final session = SessionService();
    expect(await session.hasSeenOnboarding(), isTrue);
  });

  testWidgets('continue navigates through slides to get started', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionServiceProvider.overrideWithValue(SessionService()),
        ],
        child: const MaterialApp(home: OnboardingScreen()),
      ),
    );

    expect(find.text('Continue'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Send & receive\ninstantly'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Track every\npenny'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
