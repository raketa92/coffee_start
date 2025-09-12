// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:coffee_start/features/user/data/model/user.dart';

class SignUpDto {
  String password;
  String? email;
  String phone;
  String? userName;
  String? gender;
  String? firstName;
  String? lastName;

  SignUpDto(
      {required this.password,
      this.email,
      required this.phone,
      this.userName,
      this.gender,
      this.firstName,
      this.lastName});

  Map<String, dynamic> toJson() {
    return {
      'password': password,
      'email': email,
      'phone': phone,
      'userName': userName,
      'gender': gender,
      'firstName': firstName,
      'lastName': lastName,
    };
  }
}

class SignInDto {
  String password;
  String phone;

  SignInDto({required this.password, required this.phone});

  Map<String, dynamic> toJson() {
    return {
      'password': password,
      'phone': phone,
    };
  }
}

class VerifyOtpDto {
  String phone;
  String otp;
  VerifyOtpDto({
    required this.phone,
    required this.otp,
  });

  factory VerifyOtpDto.fromMap(Map<String, dynamic> map) {
    return VerifyOtpDto(
      phone: map['phone'] as String,
      otp: map['otp'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
      'otp': otp,
    };
  }

  factory VerifyOtpDto.fromJson(String source) =>
      VerifyOtpDto.fromMap(json.decode(source) as Map<String, dynamic>);
}

class ChangePasswordOtpDto {
  String userGuid;
  String phone;
  String otp;
  ChangePasswordOtpDto({
    required this.userGuid,
    required this.phone,
    required this.otp,
  });

  factory ChangePasswordOtpDto.fromMap(Map<String, dynamic> map) {
    return ChangePasswordOtpDto(
      userGuid: map['userGuid'] as String,
      phone: map['phone'] as String,
      otp: map['otp'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userGuid': userGuid,
      'phone': phone,
      'otp': otp,
    };
  }

  factory ChangePasswordOtpDto.fromJson(String source) =>
      ChangePasswordOtpDto.fromMap(json.decode(source) as Map<String, dynamic>);
}

class ChangePhoneOtpDto {
  String userGuid;
  String phone;
  String otp;
  ChangePhoneOtpDto({
    required this.userGuid,
    required this.phone,
    required this.otp,
  });

  factory ChangePhoneOtpDto.fromMap(Map<String, dynamic> map) {
    return ChangePhoneOtpDto(
      userGuid: map['userGuid'] as String,
      phone: map['phone'] as String,
      otp: map['otp'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
      'otp': otp,
    };
  }

  factory ChangePhoneOtpDto.fromJson(String source) =>
      ChangePhoneOtpDto.fromMap(json.decode(source) as Map<String, dynamic>);
}

class ChangeEmailOtpDto {
  String userGuid;
  String email;
  String otp;
  ChangeEmailOtpDto({
    required this.userGuid,
    required this.email,
    required this.otp,
  });

  factory ChangeEmailOtpDto.fromMap(Map<String, dynamic> map) {
    return ChangeEmailOtpDto(
      userGuid: map['userGuid'] as String,
      email: map['email'] as String,
      otp: map['otp'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userGuid': userGuid,
      'email': email,
      'otp': otp,
    };
  }

  factory ChangeEmailOtpDto.fromJson(String source) =>
      ChangeEmailOtpDto.fromMap(json.decode(source) as Map<String, dynamic>);
}

class RequestOtpDto {
  String phone;
  RequestOtpDto({
    required this.phone,
  });

  factory RequestOtpDto.fromMap(Map<String, dynamic> map) {
    return RequestOtpDto(
      phone: map['phone'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
    };
  }

  factory RequestOtpDto.fromJson(String source) =>
      RequestOtpDto.fromMap(json.decode(source) as Map<String, dynamic>);
}

class AuthResponseDto {
  String accessToken;
  String refreshToken;
  UserModel user;
  AuthResponseDto({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  factory AuthResponseDto.fromJson(Map<String, dynamic> json) {
    return AuthResponseDto(
        accessToken: json['accessToken'],
        refreshToken: json['refreshToken'],
        user: UserModel.fromJson(json['user']));
  }
}

class UserSignUpResponseDto {
  UserModel user;
  UserSignUpResponseDto({
    required this.user,
  });

  factory UserSignUpResponseDto.fromJson(Map<String, dynamic> json) {
    return UserSignUpResponseDto(user: UserModel.fromJson(json));
  }
}

class TokensDto {
  String accessToken;
  String refreshToken;
  TokensDto({
    required this.accessToken,
    required this.refreshToken,
  });

  factory TokensDto.fromJson(Map<String, dynamic> json) {
    return TokensDto(
      accessToken: json['accessToken'],
      refreshToken: json['refreshToken'],
    );
  }
}

class MessageResponse {
  String message;

  MessageResponse({
    required this.message,
  });

  factory MessageResponse.fromJson(Map<String, dynamic> json) {
    return MessageResponse(
      message: json['message'],
    );
  }
}
