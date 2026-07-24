import 'package:flutter_test/flutter_test.dart';

import 'package:fincash/core/services/session_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SessionService', () {
    late SessionService service;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      service = SessionService();
    });

    test('isLoggedIn defaults to false', () async {
      expect(await service.isLoggedIn(), isFalse);
    });

    test('setLoggedIn persists value', () async {
      await service.setLoggedIn(true);
      expect(await service.isLoggedIn(), isTrue);

      await service.clearSession();
      expect(await service.isLoggedIn(), isFalse);
    });

    test('saveAuthSession persists user id', () async {
      await service.saveAuthSession('user_1');
      expect(await service.isLoggedIn(), isTrue);
      expect(await service.getUserId(), 'user_1');

      await service.clearSession();
      expect(await service.getUserId(), isNull);
    });

    test('hasSeenOnboarding defaults to false', () async {
      expect(await service.hasSeenOnboarding(), isFalse);
    });

    test('setOnboardingSeen persists value', () async {
      await service.setOnboardingSeen(true);
      expect(await service.hasSeenOnboarding(), isTrue);
    });
  });
}
