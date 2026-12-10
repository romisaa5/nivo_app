import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:nivo/core/networking/api_constants.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

/// Singleton [Dio] factory configured with Vercel cold-start timeouts,
/// required `X-API-Key` header interceptor, and debug [PrettyDioLogger].
class DioFactory {
  DioFactory._();

  static Dio? _dio;

  static Dio getDio() {
    if (_dio != null) return _dio!;

    const timeout = Duration(seconds: 25);
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: timeout,
        receiveTimeout: timeout,
        sendTimeout: timeout,
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(_ApiKeyInterceptor());

    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
      );
    }

    _dio = dio;
    return dio;
  }
}

class _ApiKeyInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[ApiConstants.apiKeyHeader] = ApiConstants.apiKey;
    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';
    handler.next(options);
  }
}
