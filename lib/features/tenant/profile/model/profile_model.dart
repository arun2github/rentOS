/// Profile model - plain Dart class holding user profile data
class ProfileModel {
  final String name;
  final String phone;
  final String email;
  final bool isKycVerified;
  final int rentPassportScore;
  final String profileImageUrl;

  ProfileModel({
    required this.name,
    required this.phone,
    required this.email,
    this.isKycVerified = false,
    this.rentPassportScore = 0,
    this.profileImageUrl = '',
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      isKycVerified: json['isKycVerified'] ?? false,
      rentPassportScore: json['rentPassportScore'] ?? 0,
      profileImageUrl: json['profileImageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'isKycVerified': isKycVerified,
      'rentPassportScore': rentPassportScore,
      'profileImageUrl': profileImageUrl,
    };
  }
}
