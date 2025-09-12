import 'package:coffee_start/core/api_response/api_response.dart';
import 'package:coffee_start/features/user/data/datasource/dto/user.dart';
import 'package:coffee_start/features/user/data/model/user.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'user_api_service.g.dart';

@RestApi()
abstract class UserApiService {
  factory UserApiService(Dio dio) = _UserApiService;

  @PUT('/user/profile/{userGuid}')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<UserModel>>> updateProfile(
      @Path("userGuid") String userGuid,
      @Body() UpdateProfileDto updateProfileDto);

  @PUT('/user/change-phone/{userGuid}')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<ResponseMessage>>> updatePhone(
      @Path("userGuid") String userGuid, @Body() UpdatePhoneDto dto);

  @PUT('/user/change-password/{userGuid}')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<ResponseMessage>>> updatePassword(
      @Path("userGuid") String userGuid, @Body() UpdatePasswordDto dto);

  @PUT('/user/change-email/{userGuid}')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<ResponseMessage>>> updateEmail(
      @Path("userGuid") String userGuid, @Body() UpdateEmailDto dto);
}
