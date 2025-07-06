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
