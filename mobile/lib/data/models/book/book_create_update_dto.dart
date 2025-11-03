import 'package:json_annotation/json_annotation.dart';

part 'book_create_update_dto.g.dart';

@JsonSerializable()
class BookCreateUpdateDto {
  final String title;
  final String? author;
  final String? description;
  final String? publisher;
  @JsonKey(name: 'published_date')
  final String? publishedDate;
  final String? isbn;
  final int? pages;
  final String? language;
  final double? price;
  @JsonKey(name: 'cover_image')
  final String? coverImage;
  final int? stock;

  BookCreateUpdateDto({
    required this.title,
    this.author,
    this.description,
    this.publisher,
    this.publishedDate,
    this.isbn,
    this.pages,
    this.language,
    this.price,
    this.coverImage,
    this.stock,
  });

  factory BookCreateUpdateDto.fromJson(Map<String, dynamic> json) =>
      _$BookCreateUpdateDtoFromJson(json);

  Map<String, dynamic> toJson() => _$BookCreateUpdateDtoToJson(this);
}
