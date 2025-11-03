import 'package:json_annotation/json_annotation.dart';
import 'book_model.dart';

part 'book_list_response.g.dart';

@JsonSerializable()
class BookListResponse {
  final List<BookModel> data;
  final PaginationMeta meta;

  BookListResponse({
    required this.data,
    required this.meta,
  });

  factory BookListResponse.fromJson(Map<String, dynamic> json) =>
      _$BookListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BookListResponseToJson(this);
}

@JsonSerializable()
class PaginationMeta {
  final int total;
  @JsonKey(name: 'per_page')
  final int perPage;
  @JsonKey(name: 'current_page')
  final int currentPage;
  @JsonKey(name: 'last_page')
  final int lastPage;

  PaginationMeta({
    required this.total,
    required this.perPage,
    required this.currentPage,
    required this.lastPage,
  });

  factory PaginationMeta.fromJson(Map<String, dynamic> json) =>
      _$PaginationMetaFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationMetaToJson(this);
}
