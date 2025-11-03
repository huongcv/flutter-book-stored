import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/home_screen.dart';
import '../presentation/notifiers/app_notifier.dart';
import '../presentation/screens/auth/login_new_screen.dart';
import '../presentation/screens/books/book_list_screen.dart';
import '../presentation/screens/books/book_detail_screen.dart';
import '../presentation/screens/books/book_form_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  // Tạo một custom Listenable để GoRouter có thể refresh
  final routerNotifier = _RouterNotifier(ref);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: routerNotifier,
    redirect: (context, state) {
      final appState = ref.read(appNotifierProvider);

      // Xử lý AsyncValue properly
      final isLogined = appState.when(
        data: (data) => data?.isLogined == true,
        loading: () => false, // Hoặc có thể return null để show loading screen
        error: (_, __) => false,
      );

      final goingToLogin = state.matchedLocation == '/login';

      // Logic redirect
      if (!isLogined && !goingToLogin) {
        return '/login';
      }
      if (isLogined && goingToLogin) {
        return '/';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreenOptimized()),
      GoRoute(
        path: '/books',
        builder: (context, state) => const BookListScreen(),
      ),
      GoRoute(
        path: '/books/create',
        builder: (context, state) => const BookFormScreen(),
      ),
      GoRoute(
        path: '/books/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return BookDetailScreen(bookId: id);
        },
      ),
      GoRoute(
        path: '/books/:id/edit',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return BookFormScreen(bookId: id);
        },
      ),
    ],
  );
});

// Custom ChangeNotifier để lắng nghe thay đổi từ appNotifierProvider
class _RouterNotifier extends ChangeNotifier {
  _RouterNotifier(this._ref) {
    // Lắng nghe thay đổi từ appNotifierProvider
    _ref.listen(
      appNotifierProvider,
      (_, __) => notifyListeners(), // Notify GoRouter khi state thay đổi
    );
  }

  final Ref _ref;

  @override
  void dispose() {
    // Cleanup nếu cần
    super.dispose();
  }
}
