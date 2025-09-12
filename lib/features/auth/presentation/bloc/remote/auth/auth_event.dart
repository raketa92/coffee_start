part of 'auth_bloc.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.started() = _Started;
  const factory AuthEvent.signUp(SignUpDto signUpDto) = _SignUp;
  const factory AuthEvent.signIn(SignInDto signInDto) = _SignIn;
  const factory AuthEvent.refreshToken(String refreshToken) = _RefreshToken;
  const factory AuthEvent.logout() = _Logout;
  const factory AuthEvent.verifyOtp(VerifyOtpDto verifyOtpDto) = _VerifyOtp;
  const factory AuthEvent.verifyChangePhoneOtp(ChangePhoneOtpDto dto) =
      _VerifyChangePhoneOtp;
  const factory AuthEvent.verifyChangePasswordOtp(ChangePasswordOtpDto dto) =
      _VerifyChangePasswordOtp;
  const factory AuthEvent.verifyChangeEmailOtp(ChangeEmailOtpDto dto) =
      _VerifyChangeEmailOtp;
  const factory AuthEvent.requestOtp(RequestOtpDto requestOtpDto) = _RequestOtp;
  const factory AuthEvent.setUser(UserEntity user) = _SetUser;
}
