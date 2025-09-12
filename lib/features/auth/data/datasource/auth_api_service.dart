import 'package:coffee_start/core/api_response/api_response.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'auth_api_service.g.dart';

@RestApi()
abstract class AuthApiService {
  factory AuthApiService(Dio dio) = _AuthApiService;

  @POST('/auth/register')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<UserSignUpResponseDto>>> signUp(
      @Body() SignUpDto signUpDto);

  @POST('/auth/login')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<AuthResponseDto>>> signIn(
      @Body() SignInDto signInDto);

  @POST('/auth/refresh-token')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<AuthResponseDto>>> refreshToken(
      @Header('Authorization') String refreshToken);

  @POST('/auth/logout')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<MessageResponse>>> logout(
      @Header('Authorization') String refreshToken);

  @POST('/otp/initial')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<AuthResponseDto>>> verifyInitialOtp(
      @Body() VerifyOtpDto dto);

  @POST('/otp/change-phone/{userGuid}')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<AuthResponseDto>>> verifyChangePhoneOtp(
      @Path("userGuid") String userGuid, @Body() ChangePhoneOtpDto dto);

  @POST('/otp/change-password/{userGuid}')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<AuthResponseDto>>> verifyChangePasswordOtp(
      @Path("userGuid") String userGuid, @Body() ChangePasswordOtpDto dto);

  @POST('/email/verify/{userGuid}')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<MessageResponse>>> verifyChangeEmail(
      @Path("userGuid") String userGuid, @Body() ChangeEmailOtpDto dto);

  @POST('/otp/request')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<AuthResponseDto>>> requestOtp(
      @Body() RequestOtpDto requestOtpDto);
}
