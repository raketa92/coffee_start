import 'dart:io';

import 'package:coffee_start/core/api_service/api_service.dart';
import 'package:coffee_start/core/resources/api_error_mapper.dart';
import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/resources/failure.dart';
import 'package:coffee_start/features/user/data/datasource/dto/user.dart';
import 'package:coffee_start/features/user/data/datasource/remote/user_api_service.dart';
import 'package:coffee_start/features/user/data/model/user.dart';
import 'package:coffee_start/features/user/domain/entities/user.dart';
import 'package:coffee_start/features/user/domain/repository/user_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class UserRepositoryImpl implements UserRepository {
  final UserApiService _userApiService;
  UserRepositoryImpl() : _userApiService = ApiServiceFactory.userApiService;
  @override
  Future<DataState<UserEntity>> updateProfile(
      UpdateProfileDto updateProfileDto) async {
    try {
      final httpResponse = await _userApiService.updateProfile(
          updateProfileDto.userGuid, updateProfileDto);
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

  @override
  Future<Either<Failure, ResponseMessage>> updatePhone(
      UpdatePhoneDto dto) async {
    try {
      final httpResponse = await _userApiService.updatePhone(dto.userGuid, dto);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        final message = httpResponse.data.result;
        return Right(message);
      } else {
        final message = httpResponse.response.data['message'] ??
            'Unknown server error during phone update.';
        return Left(Failure.server(message));
      }
    } catch (e, st) {
      return Future.value(Left(mapUnknown(e, st)));
    }
  }

  @override
  Future<Either<Failure, ResponseMessage>> updatePassword(
      UpdatePasswordDto dto) async {
    try {
      final httpResponse =
          await _userApiService.updatePassword(dto.userGuid, dto);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        final message = httpResponse.data.result;
        return Right(message);
      } else {
        final message = httpResponse.response.data['message'] ??
            'Unknown server error during password update.';
        return Left(Failure.server(message));
      }
    } catch (e, st) {
      return Future.value(Left(mapUnknown(e, st)));
    }
  }

  @override
  Future<Either<Failure, ResponseMessage>> updateEmail(
      UpdateEmailDto dto) async {
    try {
      final httpResponse = await _userApiService.updateEmail(dto.userGuid, dto);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        final message = httpResponse.data.result;
        return Right(message);
      } else {
        final message = httpResponse.response.data['message'] ??
            'Unknown server error during email update.';
        return Left(Failure.server(message));
      }
    } catch (e, st) {
      return Future.value(Left(mapUnknown(e, st)));
    }
  }
}
