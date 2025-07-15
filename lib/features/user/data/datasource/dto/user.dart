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
