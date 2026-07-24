import '../../domain/entities/wallet.dart';

class WalletModel {
  const WalletModel({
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

  Wallet toEntity() {
    return Wallet(
      id: id,
      name: name,
      balance: balance,
      currency: currency,
      icon: icon,
    );
  }

  WalletModel copyWith({
    String? id,
    String? name,
    double? balance,
    String? currency,
    String? icon,
  }) {
    return WalletModel(
      id: id ?? this.id,
      name: name ?? this.name,
      balance: balance ?? this.balance,
      currency: currency ?? this.currency,
      icon: icon ?? this.icon,
    );
  }

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      id: json['id'] as String,
      name: json['name'] as String,
      balance: (json['balance'] as num).toDouble(),
      currency: json['currency'] as String,
      icon: json['icon'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'balance': balance,
      'currency': currency,
      'icon': icon,
    };
  }
}
