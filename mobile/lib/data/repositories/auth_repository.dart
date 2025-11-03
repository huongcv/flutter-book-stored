import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:ord_base/data/models/auth/bootstrap_mobile_app_dto.dart';

import '../../core/api/response/exceptions.dart';
import '../datasources/remote/auth_service.dart';
import 'base_repository.dart';

class AuthRepository extends BaseRepository {
  final AuthService _authService;
  final FlutterSecureStorage _secureStorage;

  AuthRepository({
    required Dio dio,
    required FlutterSecureStorage secureStorage,
  }) : _authService = AuthService(dio),
       _secureStorage = secureStorage;

  Future<BootstrapMobileAppDto?> getBoostrap() async {
    final response = await safeApiCall(() => _authService.getBoostrap());
    return response;
  }

  Future<void> login(String username, String password) async {
    final response = await safeApiCall(
      () => _authService.login({'username': username, 'password': password}),
    );
    if (response.success && response.data != null) {
      final token = response.data?.token;
      if (token != null) {
        await _secureStorage.write(key: 'token', value: token);
        return;
      }
    }
    throw ServerException(response.message ?? 'Login failed');
  }

  Future<void> logout() async {
    // await safeApiCall(() => _authService.logout());
    await _clearToken();
    await _secureStorage.deleteAll();
  }

  Future<UserMobileDto?> getProfile() async {
    final response = await safeApiCall(() => _authService.getBoostrap());
    return response?.user;
  }

  Future<void> _clearToken() async {
    await _secureStorage.delete(key: 'token');
    await _secureStorage.delete(key: 'refresh_token');
  }
}
