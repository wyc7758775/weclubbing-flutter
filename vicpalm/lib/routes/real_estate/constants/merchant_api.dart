/// 企业API
class MerchantApi {
  /// 企业详情
  static const String merchantInfo = '/remote/merchant/info';

  /// 获取业务经理/事业合伙人团队成员人数
  static const String elitesCount =
      '/remote/biz/user/merchant/clerk/mine/countByParentUserIdAndCode';
}
