import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ord_base/core/config/app_config.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'interceptors/auth_interceptor.dart';
import 'interceptors/curl_logger_interceptor.dart';
import 'interceptors/error_interceptor.dart';

final apiClientProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.baseUrl,
      receiveTimeout: Duration(milliseconds: AppConfig.timeout),
      connectTimeout: Duration(milliseconds: AppConfig.timeout),
      sendTimeout: Duration(milliseconds: AppConfig.timeout),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
    ),
  );

  dio.interceptors.addAll([
    AuthInterceptor(ref), // ✅ truyền ref vào interceptor
    ErrorInterceptor(),
    CurlLoggerInterceptor(),
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
      maxWidth: 90,
    ),
  ]);

  return dio;
});
