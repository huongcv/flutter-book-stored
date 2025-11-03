import 'dart:async';

import 'package:dio/dio.dart';

import '../response/exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final error = _handleError(err);
    super.onError(error, handler);
  }

  DioException _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw TimeoutException('Connection timeout');

      case DioExceptionType.badResponse:
        switch (error.response?.statusCode) {
          case 400:
            throw BadRequestException(error.response?.data['message'] ?? 'Bad request');
          case 401:
            throw UnauthorizedException('Unauthorized');
          case 403:
            throw ForbiddenException('Forbidden');
          case 404:
            throw NotFoundException('Not found');
          case 500:
            throw InternalServerException('Internal server error');
          default:
            throw ServerException('Server error: ${error.response?.statusCode}');
        }

      case DioExceptionType.cancel:
        throw RequestCancelledException('Request cancelled');

      case DioExceptionType.unknown:
        throw NetworkException('Network error');

      default:
        throw UnknownException('Unknown error occurred');
    }
  }
}