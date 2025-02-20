import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class UserEntity with _$UserEntity {
  const factory UserEntity({
    required String guid,
    required String email,
    required String userName,
    required String firstName,
    required String lastName,
    required String phone,
    required String gender,
    required String passwordHash,
    required String role,
    required bool isVerified,
    required bool isActive,
    required DateTime lastLogin,
    required String refreshToken,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _UserEntity;

  factory UserEntity.fromJson(Map<String, dynamic> json) =>
      _$UserEntityFromJson(json);
}
