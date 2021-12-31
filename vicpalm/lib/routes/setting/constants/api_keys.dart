/// 接口字段集
class SettingApiKeys {
  /// 用户信息///////////////////////////////////////////////////////////////////

  /// 修改用户信息
  static const changeUserProfile = '/remote/auth/user/profile/edit';

  /// 修改用户简介
  static const changeUserIntro = '/remote/personal/intro';

  /// 用户密码///////////////////////////////////////////////////////////////////

  /// 修改登录密码
  static const changePassword = '/remote/auth/user/profile/change/password';

  /// 验证支付密码
  static const checkPayPassword = '/remote/personal/checkPin';

  /// 修改支付密码
  static const changePayPassword = '/remote/personal/setPin';

  /// 获取重置支付密码验证码
  static const getResetPayPasswordPhoneCode =
      '/remote/personal/pin/reset/captcha/client';

  /// 重置支付密码
  static const resetPayPassword = '/remote/personal/pin/reset';

  /// 认证中心///////////////////////////////////////////////////////////////////

  /// 获取认证信息
  static const getAuthenticationInfo = '/remote/personal/cert/find';
}
