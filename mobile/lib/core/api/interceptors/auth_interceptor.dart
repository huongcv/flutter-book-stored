import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../data/provider/auth_service_provider.dart';
import '../../../di/providers.dart';

class AuthInterceptor extends Interceptor {
  final Ref _ref;

  AuthInterceptor(this._ref);

  FlutterSecureStorage get _secureStorage => _ref.read(secureStorageProvider);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Thêm token vào header nếu có
    final token = await _secureStorage.read(key: 'token');

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Xử lý lỗi 401 - Token expired
    if (err.response?.statusCode == 401) {
      final newToken = await _refreshToken();
      if (newToken != null && newToken.isNotEmpty) {
        // Lưu lại token mới
        await _secureStorage.write(key: 'token', value: newToken);

        // Gắn token mới vào header
        final requestOptions = err.requestOptions;
        requestOptions.headers['Authorization'] = 'Bearer $newToken';

        // Thử gửi lại request
        final dio = _ref.read(dioProvider);
        try {
          final cloneResponse = await dio.fetch(requestOptions);
          return handler.resolve(cloneResponse);
        } catch (e) {
          return handler.next(err);
        }
      }
    }
    handler.next(err);
  }

  Future<String?> _refreshToken() async {
    try {
      final authRepository = _ref.read(authRepositoryProvider);
      final newToken = await authRepository.refreshToken();
      return newToken;
    } catch (e) {
      return null;
    }
  }
}
