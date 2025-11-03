import 'package:json_annotation/json_annotation.dart';

part 'bootstrap_mobile_app_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class BootstrapMobileAppDto {
  final bool isLogined;
  final UserMobileDto? user;
  final SettingMobileDto? setting;

  BootstrapMobileAppDto({required this.isLogined, this.user, this.setting});

  factory BootstrapMobileAppDto.fromJson(Map<String, dynamic> json) =>
      _$BootstrapMobileAppDtoFromJson(json);

  Map<String, dynamic> toJson() => _$BootstrapMobileAppDtoToJson(this);
}

@JsonSerializable()
class UserMobileDto {
  final String id;
  final String? tenantId;
  final String? userName;
  final String? name;
  final String? email;
  final List<String>? permissions;

  UserMobileDto({
    required this.id,
    this.tenantId,
    this.userName,
    this.name,
    this.email,
    this.permissions,
  });

  factory UserMobileDto.fromJson(Map<String, dynamic> json) =>
      _$UserMobileDtoFromJson(json);

  Map<String, dynamic> toJson() => _$UserMobileDtoToJson(this);
}

@JsonSerializable()
class SettingMobileDto {
  final String? logo;
  final Map<String, dynamic>? extendsData;

  SettingMobileDto({this.logo, this.extendsData});

  factory SettingMobileDto.fromJson(Map<String, dynamic> json) =>
      _$SettingMobileDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SettingMobileDtoToJson(this);
}
