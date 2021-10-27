/// 接口字段集
class SignApiKeys {
  /// 手机密码登录
  static const signInUsernamePassword = '/remote/login/client';

  /// 获取微信openid
  static const getWechatOpenId = '/remote/wechat/authorization_app';

  /// 微信登录
  static const signInWechat = '/remote/miniprogram/login';

  /// 手机注册
  static const signUpPhonePassword = '/remote/register/client';

  /// 获取验证码校验秘钥
  static const getCaptchaSecret = '/remote/captcha/client';

  /// 获取微信手机绑定验证码，用于微信新用户绑定手机
  static const getSignInWechatPhoneCaptcha =
      '/remote/valid/phone/wechat/captcha/client';

  /// 验证微信手机绑定验证码是否正确
  static const validSignInWechatPhoneCaptcha = '/remote/valid/phone/wechat';

  /// 获取手机验证码，用于手机注册
  static const getSignUpPhoneCaptcha = '/remote/valid/phone/captcha/client';

  /// 验证手机注册验证码是否正确
  static const validSignUpPhoneCaptcha = '/remote/valid/phone';

  /// 获取手机验证码，用于重置密码
  static const getSignResetPasswordCaptcha =
      '/remote/auth/user/profile/reset/password/captcha/client';

  /// 重置密码
  static const signResetPassword = '/remote/auth/user/profile/reset/password';
}
