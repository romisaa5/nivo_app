import 'package:dio/dio.dart';
import 'package:nivo/core/networking/api_result.dart';
import 'package:nivo/generated/l10n.dart';

/// Translates [DioException] and unexpected runtime errors into localized
/// [ApiFailure] messages using [S.current].
class ApiErrorHandler {
  const ApiErrorHandler._();

  static ApiFailure<T> handle<T>(Object error) {
    final s = S.current;

    if (error is DioException) {
      final status = error.response?.statusCode;
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.transformTimeout:
          return ApiFailure<T>(
            message: s.apiErrorTimeout,
            statusCode: status,
            isNetworkError: true,
          );
        case DioExceptionType.connectionError:
          return ApiFailure<T>(
            message: s.apiErrorNoInternet,
            statusCode: status,
            isNetworkError: true,
          );
        case DioExceptionType.badResponse:
          if (status == 401 || status == 403) {
            return ApiFailure<T>(
              message: s.apiErrorUnauthorized,
              statusCode: status,
            );
          }
          if (status == 422) {
            return ApiFailure<T>(
              message: s.apiErrorValidation,
              statusCode: status,
            );
          }
          if (status != null && status >= 500) {
            return ApiFailure<T>(
              message: s.apiErrorServer,
              statusCode: status,
            );
          }
          return ApiFailure<T>(
            message: s.apiErrorUnknown,
            statusCode: status,
          );
        case DioExceptionType.cancel:
        case DioExceptionType.badCertificate:
        case DioExceptionType.unknown:
          return ApiFailure<T>(
            message: s.apiErrorUnknown,
            statusCode: status,
          );
      }
    }

    return ApiFailure<T>(message: s.apiErrorUnknown);
  }
}
