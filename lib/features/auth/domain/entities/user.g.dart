// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserEntityImpl _$$UserEntityImplFromJson(Map<String, dynamic> json) =>
    _$UserEntityImpl(
      guid: json['guid'] as String,
      email: json['email'] as String,
      userName: json['userName'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      phone: json['phone'] as String,
      gender: json['gender'] as String,
      passwordHash: json['passwordHash'] as String,
      role: json['role'] as String,
      isVerified: json['isVerified'] as bool,
      isActive: json['isActive'] as bool,
      lastLogin: DateTime.parse(json['lastLogin'] as String),
      refreshToken: json['refreshToken'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$UserEntityImplToJson(_$UserEntityImpl instance) =>
    <String, dynamic>{
      'guid': instance.guid,
      'email': instance.email,
      'userName': instance.userName,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'phone': instance.phone,
      'gender': instance.gender,
      'passwordHash': instance.passwordHash,
      'role': instance.role,
      'isVerified': instance.isVerified,
      'isActive': instance.isActive,
      'lastLogin': instance.lastLogin.toIso8601String(),
      'refreshToken': instance.refreshToken,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
