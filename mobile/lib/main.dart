import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ord_base/router/app_router.dart';
import 'package:ord_base/router/app_router_widget.dart';

import 'core/config/app_config.dart';
import 'core/config/environment.dart';
import 'core/ui/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    // Có thể log lên Firebase Crashlytics, Sentry, v.v.
  };

  const env = String.fromEnvironment('ENV', defaultValue: 'dev');
  EnvironmentConfig.setEnvironment(
    env == 'prod' ? Environment.prod : Environment.dev,
  );

  await AppConfig.loadEnv(EnvironmentConfig.fileName);
  runApp(const ProviderScope(child: AppRouterWidget()));
 // runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Bootstrap Routing App',
      routerConfig: router,
      theme: AppTheme.getTheme(Brightness.light),
    );
  }
}
