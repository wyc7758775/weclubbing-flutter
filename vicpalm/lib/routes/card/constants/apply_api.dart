/// create by 韦斌 on 2021/9/28 09:34
/// 说明: 申请名片api
class ApplyApi {
  /// 获取企业名片申请状态
  static String getClerkApplyStateUrl =
      "/remote/biz/user/merchant/clerk/apply/check";

  /// 商家信息
  static String getMerchantInfoUrl = "/remote/biz/user/merchant/info";

  /// 获取所有名片模板
  static String getStyleAllUrl = "/remote/biz/clerk/style/getStyleAll";

  /// 申请企业名片
  static String applyMerchantClerkUrl = "/remote/biz/user/merchant/clerk/apply";
}
