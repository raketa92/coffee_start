import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';

abstract class AuthRepository {
  Future<DataState<UserSignUpResponseDto>> signUp(SignUpDto signUpDto);
  Future<DataState<AuthResponseDto>> signIn(SignInDto signInDto);
  Future<DataState<AuthResponseDto>> verifyOtp(VerifyOtpDto verifyOtpDto);
  Future<DataState<AuthResponseDto>> requestOtp(RequestOtpDto requestOtpDto);
  Future<DataState<AuthResponseDto>> refreshToken(String refreshToken);
  Future<DataState<void>> logout();
  Future<void> saveTokens(TokensDto tokens);
  Future<void> saveAccessToken(String accessToken);
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
  Future<void> clearTokens();
}
