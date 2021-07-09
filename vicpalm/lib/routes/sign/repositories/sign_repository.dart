import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_response_entity.dart';

part 'sign_repository.g.dart';

/// 请求
class SignRepository extends _SignApis {
  /// 构造
  SignRepository() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class SignApis {
  /// 构造
  factory SignApis(Dio dio) = _SignApis;

  /// 登录请求
  @POST("/remote/login/client")
  // Future<SignInResponseModel> signIn(
  Future<ApiClientResult<SignInResponseData>> signIn(
    /// 用户名
    @Query("username") String username,

    /// 密码
    @Query("password") String password,

    /// 登录方式(mobile)
    @Query("loginType") String loginType,

    /// 秘钥（RSA加密16位字符串）
    @Query("key") String key,
  );
}
