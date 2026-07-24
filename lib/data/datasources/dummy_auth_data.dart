import '../models/user_model.dart';

/// In-memory auth store — simulates a user database until APIs exist.
class DummyAuthData {
  DummyAuthData() {
    _users = List<UserModel>.from(_seedUsers);
  }

  late List<UserModel> _users;
  UserModel? _currentUser;

  static final List<UserModel> _seedUsers = [
    const UserModel(
      id: 'user_1',
      fullName: 'Alex Johnson',
      email: 'demo@fincash.com',
      phone: '+1 555 0100',
      avatarUrl: '',
      accountNumber: 'FC-2024-789012',
      password: 'password123',
    ),
  ];

  UserModel? get currentUser => _currentUser;

  UserModel? findById(String id) {
    for (final user in _users) {
      if (user.id == id) return user;
    }
    return null;
  }

  void restoreSession(String userId) {
    _currentUser = findById(userId);
  }

  UserModel login({required String email, required String password}) {
    final normalizedEmail = email.trim().toLowerCase();
    for (final user in _users) {
      if (user.email.toLowerCase() == normalizedEmail && user.password == password) {
        _currentUser = user;
        return user;
      }
    }
    throw StateError('Invalid email or password');
  }

  UserModel register({
    required String fullName,
    required String email,
    required String password,
    required String phone,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    final exists = _users.any((u) => u.email.toLowerCase() == normalizedEmail);
    if (exists) {
      throw StateError('An account with this email already exists');
    }

    final user = UserModel(
      id: 'user_${_users.length + 1}',
      fullName: fullName.trim(),
      email: normalizedEmail,
      phone: phone.trim(),
      avatarUrl: '',
      accountNumber: 'FC-2024-${(100000 + _users.length).toString()}',
      password: password,
    );

    _users.add(user);
    _currentUser = user;
    return user;
  }

  void forgotPassword({required String email}) {
    final normalizedEmail = email.trim().toLowerCase();
    final exists = _users.any((u) => u.email.toLowerCase() == normalizedEmail);
    if (!exists) {
      throw StateError('No account found with this email');
    }
    // Mock: always succeeds for existing emails.
  }

  void logout() {
    _currentUser = null;
  }
}
