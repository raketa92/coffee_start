import 'dart:io';

import 'package:coffee_start/core/api_service/api_service.dart';
import 'package:coffee_start/core/constants/storage_keys.dart';
import 'package:coffee_start/core/resources/api_error_mapper.dart';
import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/resources/failure.dart';
import 'package:coffee_start/features/auth/data/datasource/auth_api_service.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  final AuthApiService _authApiService;
  AuthRepositoryImpl() : _authApiService = ApiServiceFactory.authApiService;

  @override
  Future<DataState<bool>> logout() async {
    try {
      final refreshToken = await getRefreshToken();
      if (refreshToken != null) {
        final httpResponse =
            await _authApiService.logout('Bearer $refreshToken');
        if (httpResponse.response.statusCode != HttpStatus.ok) {
          return DataFailed(DioException(
              error: httpResponse.response.statusMessage,
              response: httpResponse.response,
              type: DioExceptionType.badResponse,
              requestOptions: httpResponse.response.requestOptions));
        }
      }
      await clearTokens();
      return const DataSuccess(true);
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<TokensDto>> refreshToken(String refreshToken) async {
    try {
      final authorization = refreshToken.startsWith('Bearer ')
          ? refreshToken
          : 'Bearer $refreshToken';
      final httpResponse = await _authApiService.refreshToken(authorization);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        final tokens = httpResponse.data.result;
        final newTokens = TokensDto(
            accessToken: tokens.accessToken, refreshToken: tokens.refreshToken);
        await saveTokens(newTokens);
        return DataSuccess(tokens);
      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            response: httpResponse.response,
            type: DioExceptionType.badResponse,
            requestOptions: httpResponse.response.requestOptions));
      }
    } on DioException catch (e) {
      await clearTokens();
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<UserSignUpResponseDto>> signUp(SignUpDto signUpDto) async {
    try {
      final httpResponse = await _authApiService.signUp(signUpDto);
      if (httpResponse.response.statusCode == HttpStatus.created) {
        return DataSuccess(httpResponse.data.result);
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
  Future<DataState<AuthResponseDto>> signIn(SignInDto signInDto) async {
    try {
      final httpResponse = await _authApiService.signIn(signInDto);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data.result);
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
  Future<void> saveTokens(TokensDto tokens) async {
    await _secureStorage.write(key: accessTokenKey, value: tokens.accessToken);
    await _secureStorage.write(
        key: refreshTokenKey, value: tokens.refreshToken);
  }

  @override
  Future<void> saveAccessToken(String accessToken) async {
    await _secureStorage.write(key: accessTokenKey, value: accessToken);
  }

  @override
  Future<String?> getAccessToken() async {
    return await _secureStorage.read(key: accessTokenKey);
  }

  @override
  Future<String?> getRefreshToken() async {
    return await _secureStorage.read(key: refreshTokenKey);
  }

  @override
  Future<void> clearTokens() async {
    await _secureStorage.delete(key: accessTokenKey);
    await _secureStorage.delete(key: refreshTokenKey);
  }

  @override
  Future<Either<Failure, AuthResponseDto>> verifyOtp(VerifyOtpDto dto) async {
    try {
      final http = await _authApiService.verifyInitialOtp(dto);
      if (http.response.statusCode == HttpStatus.ok) {
        return Right(http.data.result);
      }
      return Left(Failure.server(http.response.statusMessage));
    } catch (e, st) {
      return Left(mapUnknown(e, st));
    }
  }

  @override
  Future<Either<Failure, AuthResponseDto>> verifyChangePhoneOtp(
      ChangePhoneOtpDto dto) async {
    try {
      final http =
          await _authApiService.verifyChangePhoneOtp(dto.userGuid, dto);
      if (http.response.statusCode == HttpStatus.ok) {
        return Right(http.data.result);
      }
      return Left(Failure.server(http.response.statusMessage));
    } catch (e, st) {
      return Left(mapUnknown(e, st));
    }
  }

  @override
  Future<Either<Failure, AuthResponseDto>> verifyChangePasswordOtp(
      ChangePasswordOtpDto dto) async {
    try {
      final http =
          await _authApiService.verifyChangePasswordOtp(dto.userGuid, dto);
      if (http.response.statusCode == HttpStatus.ok) {
        return Right(http.data.result);
      }
      return Left(Failure.server(http.response.statusMessage));
    } catch (e, st) {
      return Left(mapUnknown(e, st));
    }
  }

  @override
  Future<DataState<AuthResponseDto>> requestOtp(
      RequestOtpDto requestOtpDto) async {
    try {
      final httpResponse = await _authApiService.requestOtp(requestOtpDto);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data.result);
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
  Future<Either<Failure, MessageResponse>> verifyChangeEmail(
      ChangeEmailOtpDto dto) async {
    try {
      final http = await _authApiService.verifyChangeEmail(dto.userGuid, dto);
      if (http.response.statusCode == HttpStatus.ok) {
        return Right(http.data.result);
      }
      return Left(Failure.server(http.response.statusMessage));
    } catch (e, st) {
      return Left(mapUnknown(e, st));
    }
  }
}
