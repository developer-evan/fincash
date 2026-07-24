import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fincash/core/providers/repository_providers.dart';
import 'package:fincash/core/providers/session_provider.dart';
import 'package:fincash/core/services/session_service.dart';
import 'package:fincash/data/datasources/dummy_auth_data.dart';
import 'package:fincash/data/repositories/auth_repository_impl.dart';
import 'package:fincash/features/auth/presentation/providers/auth_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AuthNotifier', () {
    late ProviderContainer container;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      container = ProviderContainer(
        overrides: [
          dummyAuthDataProvider.overrideWithValue(DummyAuthData()),
          authRepositoryProvider.overrideWith(
            (ref) => AuthRepositoryImpl(ref.watch(dummyAuthDataProvider)),
          ),
          sessionServiceProvider.overrideWithValue(SessionService()),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('login persists session and updates auth state', () async {
      final notifier = container.read(authStateProvider.notifier);

      final user = await notifier.login(
        email: 'demo@fincash.com',
        password: 'password123',
      );

      expect(user.email, 'demo@fincash.com');
      expect(container.read(authStateProvider).value?.user?.fullName, 'Alex Johnson');

      final session = SessionService();
      expect(await session.isLoggedIn(), isTrue);
      expect(await session.getUserId(), 'user_1');
    });

    test('login throws on invalid credentials', () async {
      final notifier = container.read(authStateProvider.notifier);

      expect(
        () => notifier.login(email: 'demo@fincash.com', password: 'wrong'),
        throwsA(isA<Exception>()),
      );
    });

    test('register creates account and logs in', () async {
      final notifier = container.read(authStateProvider.notifier);

      final user = await notifier.register(
        fullName: 'Jane Doe',
        email: 'jane@example.com',
        password: 'password123',
        phone: '+1 555 9999',
      );

      expect(user.fullName, 'Jane Doe');
      expect(container.read(authStateProvider).value?.isAuthenticated, isTrue);
    });

    test('logout clears auth state and session', () async {
      final notifier = container.read(authStateProvider.notifier);
      await notifier.login(email: 'demo@fincash.com', password: 'password123');

      await notifier.logout();

      expect(container.read(authStateProvider).value?.user, isNull);

      final session = SessionService();
      expect(await session.isLoggedIn(), isFalse);
      expect(await session.getUserId(), isNull);
    });
  });
}
