import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/session_service.dart';

final sessionServiceProvider = Provider<SessionService>((ref) {
  return SessionService();
});

/// Lightweight session state for routing — expanded in Step 4 (auth).
class AppSession {
  const AppSession({
    required this.isLoggedIn,
    required this.hasSeenOnboarding,
  });

  final bool isLoggedIn;
  final bool hasSeenOnboarding;

  AppSession copyWith({bool? isLoggedIn, bool? hasSeenOnboarding}) {
    return AppSession(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      hasSeenOnboarding: hasSeenOnboarding ?? this.hasSeenOnboarding,
    );
  }
}

final appSessionProvider =
    AsyncNotifierProvider<AppSessionNotifier, AppSession>(AppSessionNotifier.new);

class AppSessionNotifier extends AsyncNotifier<AppSession> {
  SessionService get _session => ref.read(sessionServiceProvider);

  @override
  Future<AppSession> build() async {
    return AppSession(
      isLoggedIn: await _session.isLoggedIn(),
      hasSeenOnboarding: await _session.hasSeenOnboarding(),
    );
  }

  Future<void> setLoggedIn(bool value) async {
    await _session.setLoggedIn(value);
    final current = state.value ?? const AppSession(isLoggedIn: false, hasSeenOnboarding: false);
    state = AsyncData(current.copyWith(isLoggedIn: value));
  }

  Future<void> setOnboardingSeen(bool value) async {
    await _session.setOnboardingSeen(value);
    final current = state.value ?? const AppSession(isLoggedIn: false, hasSeenOnboarding: false);
    state = AsyncData(current.copyWith(hasSeenOnboarding: value));
  }

  Future<void> logout() async {
    await _session.clearSession();
    final current = state.value ?? const AppSession(isLoggedIn: false, hasSeenOnboarding: false);
    state = AsyncData(current.copyWith(isLoggedIn: false));
  }
}
