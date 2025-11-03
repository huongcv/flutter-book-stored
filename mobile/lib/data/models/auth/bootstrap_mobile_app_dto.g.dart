// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bootstrap_mobile_app_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BootstrapMobileAppDto _$BootstrapMobileAppDtoFromJson(
        Map<String, dynamic> json) =>
    BootstrapMobileAppDto(
      isLogined: json['isLogined'] as bool,
      user: json['user'] == null
          ? null
          : UserMobileDto.fromJson(json['user'] as Map<String, dynamic>),
      setting: json['setting'] == null
          ? null
          : SettingMobileDto.fromJson(json['setting'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BootstrapMobileAppDtoToJson(
        BootstrapMobileAppDto instance) =>
    <String, dynamic>{
      'isLogined': instance.isLogined,
      'user': instance.user?.toJson(),
      'setting': instance.setting?.toJson(),
    };

UserMobileDto _$UserMobileDtoFromJson(Map<String, dynamic> json) =>
    UserMobileDto(
      id: json['id'] as String,
      tenantId: json['tenantId'] as String?,
      userName: json['userName'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      permissions: (json['permissions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$UserMobileDtoToJson(UserMobileDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tenantId': instance.tenantId,
      'userName': instance.userName,
      'name': instance.name,
      'email': instance.email,
      'permissions': instance.permissions,
    };

SettingMobileDto _$SettingMobileDtoFromJson(Map<String, dynamic> json) =>
    SettingMobileDto(
      logo: json['logo'] as String?,
      extendsData: json['extendsData'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$SettingMobileDtoToJson(SettingMobileDto instance) =>
    <String, dynamic>{
      'logo': instance.logo,
      'extendsData': instance.extendsData,
    };
