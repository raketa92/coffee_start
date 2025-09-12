part of 'user_bloc.dart';

@freezed
class UserEvent with _$UserEvent {
  const factory UserEvent.updateProfile(UpdateProfileDto dto) = _UpdateProfile;
  const factory UserEvent.updatePhone(UpdatePhoneDto dto) = _UpdatePhone;
  const factory UserEvent.updatePassword(UpdatePasswordDto dto) =
      _UpdatePassword;
  const factory UserEvent.updateEmail(UpdateEmailDto dto) = _UpdateEmail;
}
