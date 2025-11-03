import 'package:ord_base/data/repositories/auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/models/auth/bootstrap_mobile_app_dto.dart';
import '../../data/provider/auth_service_provider.dart';

part 'app_notifier.g.dart';

@riverpod
class AppNotifier extends _$AppNotifier {
  late final AuthRepository _repo;

  @override
  FutureOr<BootstrapMobileAppDto?> build() async {
    _repo = ref.watch(authRepositoryProvider);
    return await _loadBootstrap();
  }

  Future<BootstrapMobileAppDto?> _loadBootstrap() async {
    try {
      final res = await _repo.getBoostrap();
      return res;
    } catch (e) {
      throw Exception('Failed to load bootstrap: $e');
    }
  }

  void clear() {
    state = const AsyncValue.data(null);
  }

  Future<void> reload() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _loadBootstrap());
  }
}
