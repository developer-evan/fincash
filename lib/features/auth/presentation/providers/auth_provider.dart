import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/entities/user.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/providers/repository_providers.dart';
import '../../../../core/providers/session_provider.dart';
import '../../../../core/services/session_service.dart';

/// Holds the authenticated user — null when logged out.
class AuthState {
  const AuthState({this.user});

  final User? user;

  bool get isAuthenticated => user != null;

  AuthState copyWith({User? user}) => AuthState(user: user ?? this.user);
}

final authStateProvider =
    AsyncNotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);

class AuthNotifier extends AsyncNotifier<AuthState> {
  SessionService get _session => ref.read(sessionServiceProvider);

  @override
  Future<AuthState> build() async {
    return _restoreSession();
  }

  Future<AuthState> _restoreSession() async {
    if (!await _session.isLoggedIn()) {
      return const AuthState();
    }

    final userId = await _session.getUserId();
    if (userId == null) {
      return const AuthState();
    }

    final user = await ref.read(authRepositoryProvider).restoreUser(userId);
    return AuthState(user: user);
  }

  Future<User> login({required String email, required String password}) async {
    final user = await ref.read(authRepositoryProvider).login(
          email: email,
          password: password,
        );
    await _persistSession(user);
    state = AsyncData(AuthState(user: user));
    return user;
  }

  Future<User> register({
    required String fullName,
    required String email,
    required String password,
    required String phone,
  }) async {
    final user = await ref.read(authRepositoryProvider).register(
          fullName: fullName,
          email: email,
          password: password,
          phone: phone,
        );
    await _persistSession(user);
    state = AsyncData(AuthState(user: user));
    return user;
  }

  Future<void> forgotPassword({required String email}) {
    return ref.read(authRepositoryProvider).forgotPassword(email: email);
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).logout();
    await ref.read(appSessionProvider.notifier).logout();
    state = const AsyncData(AuthState());
  }

  Future<void> _persistSession(User user) async {
    await _session.saveAuthSession(user.id);
    await ref.read(appSessionProvider.notifier).setLoggedIn(true);
  }
}

/// Helper for screens to map [AppException] to snackbar messages.
String authErrorMessage(Object error) {
  if (error is AppException) return error.message;
  return 'Something went wrong. Please try again.';
}
