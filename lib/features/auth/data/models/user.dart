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
      required this.isActive});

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
    );
  }
}
