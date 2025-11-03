import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/models/book/book_model.dart';
import '../../data/models/book/book_list_response.dart';
import '../../data/models/book/book_create_update_dto.dart';
import '../../data/provider/book_service_provider.dart';
import '../../data/repositories/book_repository.dart';

part 'book_notifier.g.dart';

@riverpod
class BookList extends _$BookList {
  late final BookRepository _repo;
  int _currentPage = 1;
  final int _perPage = 10;
  String? _searchQuery;

  @override
  FutureOr<BookListResponse?> build() {
    _repo = ref.watch(bookRepositoryProvider);
    return _loadBooks();
  }

  Future<BookListResponse?> _loadBooks() async {
    return await _repo.getBooks(
      page: _currentPage,
      perPage: _perPage,
      search: _searchQuery,
    );
  }

  Future<void> refresh() async {
    _currentPage = 1;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _loadBooks());
  }

  Future<void> loadMore() async {
    final currentData = state.value;
    if (currentData == null) return;

    // Check if there are more pages
    if (_currentPage >= currentData.meta.lastPage) return;

    _currentPage++;

    final newData = await _repo.getBooks(
      page: _currentPage,
      perPage: _perPage,
      search: _searchQuery,
    );

    if (newData != null) {
      // Merge old and new data
      final updatedBooks = [...currentData.data, ...newData.data];
      state = AsyncValue.data(
        BookListResponse(
          data: updatedBooks,
          meta: newData.meta,
        ),
      );
    }
  }

  Future<void> search(String? query) async {
    _searchQuery = query;
    _currentPage = 1;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _loadBooks());
  }
}

@riverpod
class BookDetail extends _$BookDetail {
  late final BookRepository _repo;

  @override
  FutureOr<BookModel?> build(int bookId) {
    _repo = ref.watch(bookRepositoryProvider);
    return _loadBook(bookId);
  }

  Future<BookModel?> _loadBook(int bookId) async {
    return await _repo.getBook(bookId);
  }

  Future<void> refresh(int bookId) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _loadBook(bookId));
  }
}

@riverpod
class BookForm extends _$BookForm {
  late final BookRepository _repo;

  @override
  AsyncValue<BookModel?> build() {
    _repo = ref.watch(bookRepositoryProvider);
    return const AsyncValue.data(null);
  }

  Future<BookModel?> createBook(BookCreateUpdateDto book) async {
    state = const AsyncValue.loading();
    try {
      final result = await _repo.createBook(book);
      state = AsyncValue.data(result);
      // Refresh book list after creating
      ref.invalidate(bookListProvider);
      return result;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<BookModel?> updateBook(int id, BookCreateUpdateDto book) async {
    state = const AsyncValue.loading();
    try {
      final result = await _repo.updateBook(id, book);
      state = AsyncValue.data(result);
      // Refresh book list and detail after updating
      ref.invalidate(bookListProvider);
      ref.invalidate(bookDetailProvider(id));
      return result;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<void> deleteBook(int id) async {
    state = const AsyncValue.loading();
    try {
      await _repo.deleteBook(id);
      state = const AsyncValue.data(null);
      // Refresh book list after deleting
      ref.invalidate(bookListProvider);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }
}
