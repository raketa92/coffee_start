import 'package:coffee_start/features/auth/data/models/user.dart';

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
