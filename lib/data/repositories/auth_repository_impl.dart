import '../../core/errors/app_exception.dart';
import '../../core/errors/failures.dart';
import '../../core/utils/network_delay.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/dummy_auth_data.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._data);

  final DummyAuthData _data;

  @override
  Future<User> login({required String email, required String password}) async {
    await simulateNetworkDelay();
    try {
      return _data.login(email: email, password: password).toEntity();
    } on StateError catch (e) {
      throw AppException(AuthFailure(e.message));
    }
  }

  @override
  Future<User> register({
    required String fullName,
    required String email,
    required String password,
    required String phone,
  }) async {
    await simulateNetworkDelay();
    try {
      return _data
          .register(
            fullName: fullName,
            email: email,
            password: password,
            phone: phone,
          )
          .toEntity();
    } on StateError catch (e) {
      throw AppException(AuthFailure(e.message));
    }
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    await simulateNetworkDelay();
    try {
      _data.forgotPassword(email: email);
    } on StateError catch (e) {
      throw AppException(AuthFailure(e.message));
    }
  }

  @override
  Future<User?> getCurrentUser() async {
    await simulateNetworkDelay();
    return _data.currentUser?.toEntity();
  }

  @override
  Future<User?> restoreUser(String userId) async {
    await simulateNetworkDelay();
    final user = _data.findById(userId);
    if (user == null) return null;
    _data.restoreSession(userId);
    return user.toEntity();
  }

  @override
  Future<void> logout() async {
    await simulateNetworkDelay();
    _data.logout();
  }
}
