class Wallet {
  const Wallet({
    required this.id,
    required this.name,
    required this.balance,
    required this.currency,
    required this.icon,
  });

  final String id;
  final String name;
  final double balance;
  final String currency;
  final String icon;

  Wallet copyWith({
    String? id,
    String? name,
    double? balance,
    String? currency,
    String? icon,
  }) {
    return Wallet(
      id: id ?? this.id,
      name: name ?? this.name,
      balance: balance ?? this.balance,
      currency: currency ?? this.currency,
      icon: icon ?? this.icon,
    );
  }
}
