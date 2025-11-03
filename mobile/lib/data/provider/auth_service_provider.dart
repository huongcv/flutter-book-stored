import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ord_base/di/providers.dart';

import '../datasources/remote/auth_service.dart';
import '../repositories/auth_repository.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  final dio = ref.watch(dioProvider);
  return AuthService(dio); // dùng retrofit auto-generated
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dio = ref.watch(dioProvider);
  final secureStorage = ref.watch(secureStorageProvider);
  return AuthRepository(dio: dio, secureStorage: secureStorage);
});
