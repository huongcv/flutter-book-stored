// lib/features/auth/providers/auth_notifier.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/models/auth/bootstrap_mobile_app_dto.dart';
import '../../data/provider/auth_service_provider.dart';
import '../../data/repositories/auth_repository.dart';
import 'app_notifier.dart';

part 'auth_notifier.g.dart';

enum AuthStatus { initial, authenticated, unauthenticated, loading, error }

@riverpod
class AuthNotifier extends _$AuthNotifier {
  late final AuthRepository _repo;
  late final AppNotifier _appNotifier;

  @override
  AsyncValue<UserMobileDto?> build() {
    _repo = ref.watch(authRepositoryProvider);
    _appNotifier = ref.read(appNotifierProvider.notifier);
    return const AsyncValue.data(null);
  }

  Future<void> login(String username, String password) async {
    state = const AsyncLoading();
    try {
      state = await AsyncValue.guard(() async {
        await _repo.login(username, password);
        await _appNotifier.reload(); // Tải bootstrap sau khi login thành công
      });
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> logout() async {
    await _repo.logout();
    _appNotifier.clear();
    state = const AsyncValue.data(null);
  }

  Future<void> loadProfile() async {
    state = const AsyncValue.loading();
    try {
      final user = await _repo.getProfile();
      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
