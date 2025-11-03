class AppException implements Exception {
  final String message;
  final int? code;

  AppException(this.message, [this.code]);

  @override
  String toString() => message;
}

class ServerException extends AppException {
  ServerException(String message, [int? code]) : super(message, code);
}

class NetworkException extends AppException {
  NetworkException(String message) : super(message);
}

class TimeoutException extends AppException {
  TimeoutException(String message) : super(message);
}

class BadRequestException extends AppException {
  BadRequestException(String message) : super(message, 400);
}

class UnauthorizedException extends AppException {
  UnauthorizedException(String message) : super(message, 401);
}

class ForbiddenException extends AppException {
  ForbiddenException(String message) : super(message, 403);
}

class NotFoundException extends AppException {
  NotFoundException(String message) : super(message, 404);
}

class InternalServerException extends AppException {
  InternalServerException(String message) : super(message, 500);
}

class RequestCancelledException extends AppException {
  RequestCancelledException(String message) : super(message);
}

class UnknownException extends AppException {
  UnknownException(String message) : super(message);
}
