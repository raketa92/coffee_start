class UpdateProfileDto {
  String? email;
  String phone;
  String? userName;
  String? gender;
  String? firstName;
  String? lastName;

  UpdateProfileDto(
      {this.email,
      required this.phone,
      this.userName,
      this.gender,
      this.firstName,
      this.lastName});

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'phone': phone,
      'userName': userName,
      'gender': gender,
      'firstName': firstName,
      'lastName': lastName,
    };
  }
}
