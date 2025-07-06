import 'dart:io';

import 'package:coffee_start/core/api_service/api_service.dart';
import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/user/data/datasource/dto/user.dart';
import 'package:coffee_start/features/user/data/datasource/remote/user_api_service.dart';
import 'package:coffee_start/features/user/data/model/user.dart';
import 'package:coffee_start/features/user/domain/entities/user.dart';
import 'package:coffee_start/features/user/domain/repository/user_repository.dart';
import 'package:dio/dio.dart';

class UserRepositoryImpl implements UserRepository {
  final UserApiService _userApiService;
  UserRepositoryImpl() : _userApiService = ApiServiceFactory.userApiService;
  @override
  Future<DataState<UserEntity>> updateProfile(
      UpdateProfileDto updateProfileDto) async {
    try {
      final httpResponse =
          await _userApiService.updateProfile(updateProfileDto.userGuid, updateProfileDto);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        final user = httpResponse.data.result;
        final UserEntity userEntity = UserModel.toEntity(user);
        return DataSuccess(userEntity);
      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            response: httpResponse.response,
            type: DioExceptionType.badResponse,
            requestOptions: httpResponse.response.requestOptions));
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }
}
