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
  Future<HttpResponse<ApiResponse<AuthResponseDto>>> signUp(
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
  Future<HttpResponse<ApiResponse<LogoutResponse>>> logout(
      @Header('Authorization') String refreshToken);
}
