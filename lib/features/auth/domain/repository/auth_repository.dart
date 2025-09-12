import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/resources/failure.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<DataState<UserSignUpResponseDto>> signUp(SignUpDto signUpDto);
  Future<DataState<AuthResponseDto>> signIn(SignInDto signInDto);
  Future<Either<Failure, AuthResponseDto>> verifyOtp(VerifyOtpDto dto);
  Future<Either<Failure, AuthResponseDto>> verifyChangePhoneOtp(
      ChangePhoneOtpDto dto);
  Future<Either<Failure, AuthResponseDto>> verifyChangePasswordOtp(
      ChangePasswordOtpDto dto);
  Future<Either<Failure, MessageResponse>> verifyChangeEmail(
      ChangeEmailOtpDto dto);
  Future<DataState<AuthResponseDto>> requestOtp(RequestOtpDto requestOtpDto);
  Future<DataState<AuthResponseDto>> refreshToken(String refreshToken);
  Future<DataState<void>> logout();
  Future<void> saveTokens(TokensDto tokens);
  Future<void> saveAccessToken(String accessToken);
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
  Future<void> clearTokens();
}
