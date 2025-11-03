import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ord_base/di/providers.dart';

import '../datasources/remote/book_service.dart';
import '../repositories/book_repository.dart';

final bookServiceProvider = Provider<BookService>((ref) {
  final dio = ref.watch(dioProvider);
  return BookService(dio);
});

final bookRepositoryProvider = Provider<BookRepository>((ref) {
  final bookService = ref.watch(bookServiceProvider);
  return BookRepository(bookService: bookService);
});
