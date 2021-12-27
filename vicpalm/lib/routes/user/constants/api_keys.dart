///
class UserApiKeys {
  /// 用户详情
  static const String getUserInfo = '/remote/personal/info/detail';

  /// 用户商家详情
  static const String getMerchantInfo = '/remote/merchant/info/audit';

  /// 用户是否有支付密码
  static const String checkPersonalHavePin = '/remote/personal/havePin';

  /// 获取雷达数据
  static const String getOverviewByMerchantCode =
      '/remote/radar/merchant/customer/overview';

  /// 获取人员管理数据
  static const String getManagementSasByMerchantCode =
      '/remote/radar/merchant/getManagementSas';
}
