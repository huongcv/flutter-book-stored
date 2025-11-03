import 'package:json_annotation/json_annotation.dart';

part 'book_model.g.dart';

@JsonSerializable()
class BookModel {
  final int id;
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
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  BookModel({
    required this.id,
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
    this.createdAt,
    this.updatedAt,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) =>
      _$BookModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookModelToJson(this);
}
