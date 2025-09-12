// ignore_for_file: public_member_api_docs, sort_constructors_first
class UpdateProfileDto {
  String userGuid;
  String? userName;
  String? gender;
  String? firstName;
  String? lastName;

  UpdateProfileDto(
      {required this.userGuid,
      this.userName,
      this.gender,
      this.firstName,
      this.lastName});

  Map<String, dynamic> toJson() {
    return {
      'userGuid': userGuid,
      'userName': userName,
      'gender': gender,
      'firstName': firstName,
      'lastName': lastName,
    };
  }
}

class UpdatePhoneDto {
  String userGuid;
  String phone;

  UpdatePhoneDto({
    required this.userGuid,
    required this.phone,
  });

  Map<String, dynamic> toJson() {
    return {
      'userGuid': userGuid,
      'phone': phone,
    };
  }
}

class UpdatePasswordDto {
  String userGuid;
  String password;
  String oldPassword;

  UpdatePasswordDto({
    required this.userGuid,
    required this.password,
    required this.oldPassword,
  });

  Map<String, dynamic> toJson() {
    return {
      'userGuid': userGuid,
      'password': password,
      'oldPassword': oldPassword,
    };
  }
}

class UpdateEmailDto {
  String userGuid;
  String email;

  UpdateEmailDto({
    required this.userGuid,
    required this.email,
  });

  Map<String, dynamic> toJson() {
    return {
      'userGuid': userGuid,
      'email': email,
    };
  }
}

class ResponseMessage {
  String message;

  ResponseMessage({
    required this.message,
  });

  Map<String, dynamic> toJson() {
    return {
      'message': message,
    };
  }

  factory ResponseMessage.fromJson(Map<String, dynamic> json) {
    return ResponseMessage(
      message: json['message'],
    );
  }
}
