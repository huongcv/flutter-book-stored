import 'package:ord_base/data/models/user/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';

abstract class IAuthLocalDataSource {
  Future<void> saveToken(String token);

  Future<void> saveRefreshToken(String refreshToken);

  Future<String?> getToken();

  Future<String?> getRefreshToken();

  Future<void> clearTokens();

  Future<void> saveUser(UserModel user);

  Future<UserModel?> getUser();

  Future<void> clearUser();
}

class AuthLocalDataSource implements IAuthLocalDataSource {
  final SharedPreferences sharedPreferences;
  final FlutterSecureStorage secureStorage;

  static const String _tokenKey = 'auth_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userKey = 'cached_user';

  AuthLocalDataSource({
    required this.sharedPreferences,
    required this.secureStorage,
  });

  @override
  Future<void> saveToken(String token) async {
    await secureStorage.write(key: _tokenKey, value: token);
  }

  @override
  Future<void> saveRefreshToken(String refreshToken) async {
    await secureStorage.write(key: _refreshTokenKey, value: refreshToken);
  }

  @override
  Future<String?> getToken() async {
    return await secureStorage.read(key: _tokenKey);
  }

  @override
  Future<String?> getRefreshToken() async {
    return await secureStorage.read(key: _refreshTokenKey);
  }

  @override
  Future<void> clearTokens() async {
    await secureStorage.delete(key: _tokenKey);
    await secureStorage.delete(key: _refreshTokenKey);
  }

  @override
  Future<void> saveUser(UserModel user) async {
    final userJson = {
      'id': user.id,
      'name': user.name,
      'email': user.email,
      'avatar': user.avatar,
      'createdAt': user.createdAt?.toIso8601String(),
    };
    await sharedPreferences.setString(_userKey, json.encode(userJson));
  }

  @override
  Future<UserModel?> getUser() async {
    final userString = sharedPreferences.getString(_userKey);
    if (userString != null) {
      final userJson = json.decode(userString);
      return UserModel(
        id: userJson['id'],
        name: userJson['name'],
        email: userJson['email'],
        avatar: userJson['avatar'],
        createdAt: userJson['createdAt'] != null
            ? DateTime.parse(userJson['createdAt'])
            : null,
      );
    }
    return null;
  }

  @override
  Future<void> clearUser() async {
    await sharedPreferences.remove(_userKey);
  }
}
