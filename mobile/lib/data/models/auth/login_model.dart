import 'package:json_annotation/json_annotation.dart';

part 'login_model.g.dart';

@JsonSerializable()
class LoginModel {
  final String userName;
  final String password;

  LoginModel({required this.userName, required this.password});

  /// Chuyển JSON → LoginModel
  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);

  /// Chuyển LoginModel → JSON
  Map<String, dynamic> toJson() => _$LoginModelToJson(this);
}

@JsonSerializable()
class LoginOutputDto {
  @JsonKey(name: 'access_token')
  final String token;

  @JsonKey(name: 'refresh_token')
  final String? refreshToken;

  LoginOutputDto(this.token, this.refreshToken);

  factory LoginOutputDto.fromJson(Map<String, dynamic> json) =>
      _$LoginOutputDtoFromJson(json);

  Map<String, dynamic> toJson() => _$LoginOutputDtoToJson(this);
}
