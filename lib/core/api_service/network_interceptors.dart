import 'package:coffee_start/core/constants/backend_routes.dart';
import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/auth/domain/repository/auth_repository.dart';
import 'package:coffee_start/injection_container.dart';
import 'package:dio/dio.dart';

class NetworkInterceptors extends InterceptorsWrapper {
  late final AuthRepository _authRepository = sl<AuthRepository>();
  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      if (isPublicRoute(options.path) || isRefreshTokenRoute(options.path)) {
        return handler.next(options);
      }
      String? token = await _authRepository.getAccessToken();
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      } else {
        if (isProtectedRoute(options.path)) {
          return handler.reject(DioException(
            error: 'Authentication required',
            type: DioExceptionType.cancel,
            requestOptions: options,
          ));
        }
      }
    } catch (e) {
      print("Error fetching token: $e");
    }
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    try {
      if (err.response?.statusCode == 401) {
        final refreshToken = await _authRepository.getRefreshToken();
        if (refreshToken != null) {
          final refreshedToken =
              await _authRepository.refreshToken(refreshToken);
          if (refreshedToken is! DataSuccess || refreshedToken.data == null) {
            return handler.next(err);
          }
          err.requestOptions.headers['Authorization'] =
              'Bearer ${refreshedToken.data!.accessToken}';
          final retryDio = Dio(BaseOptions(baseUrl: err.requestOptions.baseUrl));
          final retryRequest = await retryDio.request(
            err.requestOptions.path,
            options: Options(
              method: err.requestOptions.method,
              headers: err.requestOptions.headers,
            ),
            data: err.requestOptions.data,
            queryParameters: err.requestOptions.queryParameters,
          );
          return handler.resolve(retryRequest);
        }
      }
      return handler.next(err);
    } catch (e) {
      return handler.reject(DioException(
        error: 'Error refreshing token',
        type: DioExceptionType.unknown,
        requestOptions: err.requestOptions,
      ));
    }
  }

  bool isPublicRoute(String path) {
    return publicRoutes.contains(path);
  }

  bool isProtectedRoute(String path) {
    return protectedRoutes.contains(path);
  }

  bool isRefreshTokenRoute(String path) {
    return refreshTokenRoutes.contains(path);
  }
}
