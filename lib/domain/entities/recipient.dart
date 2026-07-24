class Recipient {
  const Recipient({
    required this.id,
    required this.name,
    required this.accountOrPhone,
    required this.avatarUrl,
  });

  final String id;
  final String name;
  final String accountOrPhone;
  final String avatarUrl;
}
