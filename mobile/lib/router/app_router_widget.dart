import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/ui/theme/app_theme.dart';
import '../presentation/notifiers/app_notifier.dart';
import 'app_router.dart';

/// Widget bao GoRouter, xử lý loading/error khi AppNotifier đang load
class AppRouterWidget extends ConsumerWidget {
  const AppRouterWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appNotifierProvider);

    return appState.when(
      data: (_) {
        // Khi load xong bootstrap => render router thật
        final router = ref.watch(routerProvider);
        return MaterialApp.router(
          routerConfig: router,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.getTheme(Brightness.light),
        );
      },
      loading: () {
        // Khi đang load bootstrap => hiển thị loading
        return const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(body: Center(child: CircularProgressIndicator())),
        );
      },
      error: (err, _) {
        // Khi load bootstrap lỗi => hiển thị thông báo
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Không thể tải ứng dụng:\n$err'),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () =>
                        ref.read(appNotifierProvider.notifier).reload(),
                    child: const Text('Thử lại'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
