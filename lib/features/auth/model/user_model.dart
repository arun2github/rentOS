/// User model - plain Dart class holding user data
class UserModel {
  final String id;
  final String name;
  final String phone;
  final bool isKycVerified;
  final int rentPassportScore;

  UserModel({
    required this.id,
    required this.name,
    required this.phone,
    this.isKycVerified = false,
    this.rentPassportScore = 0,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      isKycVerified: json['isKycVerified'] ?? false,
      rentPassportScore: json['rentPassportScore'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'isKycVerified': isKycVerified,
      'rentPassportScore': rentPassportScore,
    };
  }
}
