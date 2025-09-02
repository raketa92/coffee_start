import 'package:dio/dio.dart';
import 'failure.dart';

Failure mapDioError(DioException e) {
  final status = e.response?.statusCode ?? 0;
  final msg = e.response?.data is Map ? e.response?.data['message']?.toString() : e.message;

  if (e.type == DioExceptionType.connectionTimeout ||
      e.type == DioExceptionType.receiveTimeout ||
      e.type == DioExceptionType.sendTimeout) {
    return const Failure.network('Connection timeout');
  }
  if (e.type == DioExceptionType.connectionError) {
    return const Failure.network('No internet connection');
  }
  if (status == 401) return Failure.unauthorized(msg);
  if (status == 403) return Failure.forbidden(msg);
  if (status == 404) return Failure.notFound(msg);
  if (status >= 400 && status < 500) return Failure.validation(msg);
  if (status >= 500) return Failure.server(msg);
  return Failure.unknown(msg);
}

Failure mapUnknown(Object e, [StackTrace? _]) =>
    e is DioException ? mapDioError(e) : Failure.unknown(e.toString());

String failureMessage(Failure f) => f.when(
    network: (m) => m ?? 'Network error',
    unauthorized: (m) => m ?? 'Unauthorized',
    forbidden: (m) => m ?? 'Forbidden',
    notFound: (m) => m ?? 'Not found',
    validation: (m) => m ?? 'Invalid input',
    server: (m) => m ?? 'Server error',
    cache: (m) => m ?? 'Cache error',
    unknown: (m) => m ?? 'Unexpected error',
  );