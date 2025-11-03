import 'package:dio/dio.dart';

import '../../core/api/response/exceptions.dart';

abstract class BaseRepository {
  AppException handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutException('Connection timeout');

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final message = error.response?.data?['message'] ?? 'Server error';

        switch (statusCode) {
          case 400:
            return BadRequestException(message);
          case 401:
            return UnauthorizedException(message);
          case 403:
            return ForbiddenException(message);
          case 404:
            return NotFoundException(message);
          case 422:
            final errors = error.response?.data?['errors'];
            if (errors != null && errors is Map) {
              final firstError = errors.values.first;
              if (firstError is List && firstError.isNotEmpty) {
                return BadRequestException(firstError.first);
              }
            }
            return BadRequestException(message);
          case 500:
            return InternalServerException(message);
          default:
            return ServerException('Server error: $statusCode');
        }

      case DioExceptionType.cancel:
        return RequestCancelledException('Request cancelled');

      case DioExceptionType.connectionError:
        return NetworkException('No internet connection');

      default:
        return UnknownException('Something went wrong');
    }
  }

  Future<T> safeApiCall<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw handleDioError(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }
}
