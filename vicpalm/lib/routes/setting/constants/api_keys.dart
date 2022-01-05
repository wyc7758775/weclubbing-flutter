/// 接口字段集
class SettingApiKeys {
  /// 用户信息///////////////////////////////////////////////////////////////////

  /// 修改用户信息
  static const changeUserProfile = '/remote/auth/user/profile/edit';

  /// 修改用户简介
  static const changeUserIntro = '/remote/personal/intro';

  /// 获取注销账户验证码
  static const getDeleteAccountPhoneCode =
      '/remote/personal/profile/delete/apply/phone/captcha/client';

  /// 注销账户申请
  static const deleteAccountApply =
      '/remote/personal/profile/delete/apply/phone';

  /// 注销账户
  static const deleteAccount = '/remote/auth/user/profile';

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

  /// 获取微信认证信息
  static const getAuthenticationWechatInfo = '/remote/personal/wechat';

  /// 绑定微信
  static const bindWechat = '/remote/personal/profile/login/binding/wechat';

  /// 解绑微信
  static const unbindWechat = '/remote/personal/profile/login/unbinding/wechat';

  /// 获取更改手机验证码
  static const getChangePhoneCode = '/remote/personal/cert/captcha/client';

  /// 更改手机
  static const changePhone = '/remote/personal/cert/savePhone';
}
