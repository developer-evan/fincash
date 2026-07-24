import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> login({required String email, required String password});

  Future<User> register({
    required String fullName,
    required String email,
    required String password,
    required String phone,
  });

  Future<void> forgotPassword({required String email});

  Future<User?> getCurrentUser();

  Future<User?> restoreUser(String userId);

  Future<void> logout();
}
