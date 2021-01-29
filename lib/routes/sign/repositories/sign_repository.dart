import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:weclubbing/commons/api_client/api_client.dart';

import 'package:weclubbing/routes/sign/models/sign_in_response_model.dart';

part 'sign_repository.g.dart';

/// 请求
class SignRepository extends _SignApis {
  // ignore: unused_field
  final ApiClient _apiClient;

  /// 初始化
  SignRepository(this._apiClient) : super(_apiClient.dio);
}

/// 请求
@RestApi()
abstract class SignApis {
  /// 初始化
  factory SignApis(Dio dio) = _SignApis;

  /// 登录请求
  @POST("/remote/login/client")
  Future<SignInResponseModel> signIn(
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
