import '../../domain/entities/recipient.dart';

class RecipientModel {
  const RecipientModel({
    required this.id,
    required this.name,
    required this.accountOrPhone,
    required this.avatarUrl,
  });

  final String id;
  final String name;
  final String accountOrPhone;
  final String avatarUrl;

  Recipient toEntity() {
    return Recipient(
      id: id,
      name: name,
      accountOrPhone: accountOrPhone,
      avatarUrl: avatarUrl,
    );
  }

  factory RecipientModel.fromJson(Map<String, dynamic> json) {
    return RecipientModel(
      id: json['id'] as String,
      name: json['name'] as String,
      accountOrPhone: json['accountOrPhone'] as String,
      avatarUrl: json['avatarUrl'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'accountOrPhone': accountOrPhone,
      'avatarUrl': avatarUrl,
    };
  }
}
