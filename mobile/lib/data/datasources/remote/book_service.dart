import 'package:dio/dio.dart';
import 'package:ord_base/core/api/response/base_response.dart';
import 'package:ord_base/data/models/book/book_model.dart';
import 'package:ord_base/data/models/book/book_list_response.dart';
import 'package:ord_base/data/models/book/book_create_update_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'book_service.g.dart';

@RestApi()
abstract class BookService {
  factory BookService(Dio dio, {String baseUrl}) = _BookService;

  @GET('/api/books')
  Future<BaseResponse<BookListResponse>> getBooks(
    @Query('page') int page,
    @Query('per_page') int perPage,
    @Query('search') String? search,
  );

  @GET('/api/books/{id}')
  Future<BaseResponse<BookModel>> getBook(@Path('id') int id);

  @POST('/api/books')
  Future<BaseResponse<BookModel>> createBook(
    @Body() BookCreateUpdateDto book,
  );

  @PUT('/api/books/{id}')
  Future<BaseResponse<BookModel>> updateBook(
    @Path('id') int id,
    @Body() BookCreateUpdateDto book,
  );

  @DELETE('/api/books/{id}')
  Future<BaseResponse> deleteBook(@Path('id') int id);
}
