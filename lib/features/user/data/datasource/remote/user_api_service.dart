import 'package:coffee_start/core/api_response/api_response.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/user/data/datasource/dto/user.dart';
import 'package:coffee_start/features/user/data/model/user.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'user_api_service.g.dart';

@RestApi()
abstract class UserApiService {
  factory UserApiService(Dio dio) = _UserApiService;

  @POST('/user/{userGuid}')
  @Headers({
    'Content-Type': 'application/json',
  })
  Future<HttpResponse<ApiResponse<UserModel>>> updateProfile(
      @Body() UpdateProfileDto updateProfileDto);
}
