import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_response_entity.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_open_id_response_entity_entity.dart';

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

  /// 微信登录请求
  @POST("/remote/miniprogram/login")
  Future<ApiClientResult<SignInResponseData>> signInWechat(
    /// 微信appId
    @Query("appId") String appId,

    /// openId
    @Query("openId") String openId,

    /// unionId
    @Query("unionId") String unionId,

    /// 手机号码，如果新用户绑定手机时候一起传上来
    @Query("phone") String phone,

    /// 秘钥（RSA加密16位字符串）
    @Query("key") String key,
  );

  ///获取微信openid
  @POST("/remote/wechat/authorization_app")
  Future<ApiClientResult<SignInOpenIdResponseEntityEntity>> getOpenId(
    /// 微信授权返回code
    @Query("code") String code,
  );

  /// 微信登录新用户手机绑定
  @POST("/remote/valid/phone/wechat")
  Future<ApiClientResult<dynamic>> signBindingPhone(
    /// 手机号码
    @Query("phone") String phone,

    /// 手机验证码
    @Query("captcha") String captcha,

    /// 随机数key
    @Query("key") String key,
  );

  /// 获取微信手机验证码,微信绑定手机用
  @POST("/remote/valid/phone/wechat/captcha/client")
  Future<ApiClientResult<dynamic>> getCaptchaCode(
    /// 手机号码
    @Query("phone") String phone,

    /// 验证码校验返回的data加密
    @Query("captcha") String captcha,

    /// 加密key
    @Query("key") String key,
  );

  /// 获取手机验证码，手机注册用
  @POST("/remote/valid/phone/captcha/client")
  Future<ApiClientResult<dynamic>> getPhoneCaptchaCode(
    /// 手机号码
    @Query("phone") String phone,

    /// 验证码校验返回的data加密
    @Query("captcha") String captcha,

    /// 加密key
    @Query("key") String key,
  );

  /// 验证验证码是否正确，手机注册用
  @POST("/remote/valid/phone")
  Future<ApiClientResult<dynamic>> validCaptchaCode(
    /// 手机号码
    @Query("phone") String phone,

    /// 验证码校验返回的data加密
    @Query("captcha") String captcha,

    /// 加密key
    @Query("key") String key,
  );

  /// 手机注册
  @POST("/remote/register/client")
  Future<ApiClientResult<SignInResponseData>> register(
    /// 手机号码
    @Query("phone") String phone,

    /// 验证码校验返回的data加密
    @Query("captcha") String captcha,

    /// 校验的验证码
    @Query("validCaptcha") bool validCaptcha,

    /// 加密key
    @Query("key") String key,

    /// 加密key
    @Query("password") String password,
  );

  /// 获取验证码前校验
  @POST("/remote/captcha/client")
  Future<ApiClientResult<dynamic>> captchaClient(
    /// 对应的获取验证码应用接口
    @Query("url") String url,

    /// 随机数key
    @Query("key") String key,
  );
}
