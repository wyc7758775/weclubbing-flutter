import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_response_entity.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/models/get_wechat_open_id_response_entity.dart';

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

  /// 手机密码登录
  @POST("/remote/login/client")
  Future<ApiClientResult<SignInResponseData>> signInUsernamePassword({
    /// 用户名
    @Query("username") required String username,

    /// 密码
    @Query("password") required String password,

    /// 登录方式(mobile)
    @Query("loginType") required String loginType,

    /// 秘钥（RSA加密16位字符串）
    @Query("key") required String key,
  });

  /// 获取微信openid
  @POST("/remote/wechat/authorization_app")
  Future<ApiClientResult<GetWechatOpenIdResponseData>> getWechatOpenId({
    /// 微信授权返回code
    @Query("code") required String code,
  });

  /// 微信登录
  @POST("/remote/miniprogram/login")
  Future<ApiClientResult<SignInResponseData>> signInWechat({
    /// 微信appId
    @Query("appId") required String appId,

    /// openId
    @Query("openId") required String openId,

    /// unionId
    @Query("unionId") required String unionId,

    /// 手机号码，如果新用户绑定手机时候一起传上来
    @Query("phone") required String? phone,

    /// 秘钥（RSA加密16位字符串）
    @Query("key") required String key,
  });

  /// 手机注册
  @POST("/remote/register/client")
  Future<ApiClientResult<SignInResponseData>> signUpPhonePassword({
    /// 手机号码
    @Query("phone") required String phone,

    /// 验证码校验返回的data加密
    @Query("captcha") required String captcha,

    /// 校验的验证码
    @Query("validCaptcha") required bool validCaptcha,

    /// 加密key
    @Query("key") required String key,

    /// 密码
    @Query("password") required String password,
  });

  /// 获取验证码校验秘钥
  @POST("/remote/captcha/client")
  Future<ApiClientResult<String>> getCaptchaSecret({
    /// 对应的获取验证码应用接口链接，需加密
    @Query("url") required String url,

    /// 随机数key，需加密
    @Query("key") required String key,
  });

  /// 获取微信手机绑定验证码，用于微信新用户绑定手机
  @POST("/remote/valid/phone/wechat/captcha/client")
  Future<ApiClientResult<dynamic>> getSignInWechatPhoneCaptcha({
    /// 手机号码
    @Query("phone") required String phone,

    /// 验证码校验秘钥，需解密，对应调用 [getCaptchaSecret] 返回字符再解密
    @Query("captcha") required String captcha,

    /// 随机数key，对应 [getCaptchaSecret] 中的 key
    @Query("key") required String key,
  });

  /// 验证微信手机绑定验证码是否正确
  @POST("/remote/valid/phone/wechat")
  Future<ApiClientResult<String>> validSignInWechatPhoneCaptcha({
    /// 手机号码
    @Query("phone") required String phone,

    /// 手机验证码
    @Query("captcha") required String captcha,

    /// 随机数key
    @Query("key") required String key,
  });

  /// 获取手机验证码，用于手机注册
  @POST("/remote/valid/phone/captcha/client")
  Future<ApiClientResult<String>> getSignUpPhoneCaptcha({
    /// 手机号码
    @Query("phone") required String phone,

    /// 验证码校验秘钥，需解密，对应调用 [getCaptchaSecret] 返回字符再解密
    @Query("captcha") required String captcha,

    /// 随机数key，对应 [getCaptchaSecret] 中的 key
    @Query("key") required String key,
  });

  /// 验证手机注册验证码是否正确
  @POST("/remote/valid/phone")
  Future<ApiClientResult<dynamic>> validSignUpPhoneCaptcha({
    /// 手机号码
    @Query("phone") required String phone,

    /// 验证码校验返回的data加密
    @Query("captcha") required String captcha,

    /// 加密key
    @Query("key") required String key,
  });

  /// 获取手机验证码，用于重置密码
  @POST("/remote/auth/user/profile/reset/password/captcha/client")
  Future<ApiClientResult<String>> getSignResetPasswordCaptcha({
    /// 手机号码
    @Query("phone") required String phone,

    /// 验证码校验秘钥，需解密，对应调用 [getCaptchaSecret] 返回字符再解密
    @Query("captcha") required String captcha,

    /// 随机数key，对应 [getCaptchaSecret] 中的 key
    @Query("key") required String key,
  });

  /// 重置密码
  @POST("/remote/auth/user/profile/reset/password")
  Future<ApiClientResult<String>> signResetPassword({
    /// 手机号码
    @Query("phone") required String phone,

    /// 验证码校验秘钥，需解密，对应调用 [getCaptchaSecret] 返回字符再解密
    @Query("captcha") required String captcha,

    /// 随机数key，对应 [getCaptchaSecret] 中的 key
    @Query("key") required String key,

    /// 密码
    @Query("password") required String password,
  });
}
