import 'package:dio/dio.dart';
import 'package:ord_base/core/api/response/base_response.dart';
import 'package:ord_base/data/models/auth/login_model.dart';
import 'package:ord_base/data/models/user/user_model.dart';
import 'package:retrofit/retrofit.dart';

import '../../models/auth/bootstrap_mobile_app_dto.dart';

part 'auth_service.g.dart';

@RestApi()
abstract class AuthService {
  factory AuthService(Dio dio, {String baseUrl}) = _AuthService;

  @GET('/api/mobile/boostrap')
  Future<BootstrapMobileAppDto> getBoostrap();

  @POST('/api/auth/login')
  Future<BaseResponse<LoginOutputDto>> login(@Body() Map<String, dynamic> data);

  @POST('/api/auth/refresh-token')
  Future<BaseResponse<LoginOutputDto>> refreshToken(
      @Body() Map<String, dynamic> data);

  @POST('/auth/logout')
  Future<BaseResponse> logout();

  @GET('/auth/profile')
  Future<BaseResponse<UserModel>> getProfile();
}
