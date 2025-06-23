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

class LogoutResponse {
  String message;

  LogoutResponse({
    required this.message,
  });

  factory LogoutResponse.fromJson(Map<String, dynamic> json) {
    return LogoutResponse(
      message: json['message'],
    );
  }
}
