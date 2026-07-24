/// Pure business object — no Flutter, no JSON dependencies.
class User {
  const User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.avatarUrl,
    required this.accountNumber,
  });

  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String avatarUrl;
  final String accountNumber;
}
