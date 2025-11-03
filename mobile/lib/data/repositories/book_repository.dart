import 'package:ord_base/core/api/response/exceptions.dart';
import 'package:ord_base/data/models/book/book_model.dart';
import 'package:ord_base/data/models/book/book_list_response.dart';
import 'package:ord_base/data/models/book/book_create_update_dto.dart';

import '../datasources/remote/book_service.dart';
import 'base_repository.dart';

class BookRepository extends BaseRepository {
  final BookService _bookService;

  BookRepository({
    required BookService bookService,
  }) : _bookService = bookService;

  Future<BookListResponse?> getBooks({
    int page = 1,
    int perPage = 10,
    String? search,
  }) async {
    final response = await safeApiCall(
      () => _bookService.getBooks(page, perPage, search),
    );

    if (response.success && response.data != null) {
      return response.data;
    }
    throw ServerException(response.message ?? 'Failed to load books');
  }

  Future<BookModel?> getBook(int id) async {
    final response = await safeApiCall(() => _bookService.getBook(id));

    if (response.success && response.data != null) {
      return response.data;
    }
    throw ServerException(response.message ?? 'Failed to load book');
  }

  Future<BookModel?> createBook(BookCreateUpdateDto book) async {
    final response = await safeApiCall(() => _bookService.createBook(book));

    if (response.success && response.data != null) {
      return response.data;
    }
    throw ServerException(response.message ?? 'Failed to create book');
  }

  Future<BookModel?> updateBook(int id, BookCreateUpdateDto book) async {
    final response = await safeApiCall(
      () => _bookService.updateBook(id, book),
    );

    if (response.success && response.data != null) {
      return response.data;
    }
    throw ServerException(response.message ?? 'Failed to update book');
  }

  Future<void> deleteBook(int id) async {
    final response = await safeApiCall(() => _bookService.deleteBook(id));

    if (!response.success) {
      throw ServerException(response.message ?? 'Failed to delete book');
    }
  }
}
