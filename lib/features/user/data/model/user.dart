import 'package:coffee_start/features/user/domain/entities/user.dart';

class UserModel {
  final String guid;
  final String? email;
  final String? userName;
  final String? firstName;
  final String? lastName;
  final String phone;
  final String? gender;
  final String role;
  final bool isVerified;
  final bool isActive;
  final DateTime lastLogin;

  const UserModel(
      {required this.guid,
      this.email,
      this.userName,
      this.firstName,
      this.lastName,
      this.gender,
      required this.phone,
      required this.role,
      required this.isVerified,
      required this.isActive,
      required this.lastLogin});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      guid: json['guid'],
      email: json['email'],
      userName: json['userName'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      phone: json['phone'],
      gender: json['gender'],
      role: json['role'],
      isVerified: json['isVerified'],
      isActive: json['isActive'],
      lastLogin: DateTime.parse(json['lastLogin']),
    );
  }

  static UserEntity toEntity(UserModel model) {
    return UserEntity(
        guid: model.guid,
        email: model.email ?? '',
        userName: model.userName ?? '',
        firstName: model.firstName ?? '',
        lastName: model.lastName ?? '',
        phone: model.phone,
        gender: model.gender ?? '',
        role: model.role,
        isVerified: model.isVerified,
        isActive: model.isActive,
        lastLogin: model.lastLogin);
  }
}
