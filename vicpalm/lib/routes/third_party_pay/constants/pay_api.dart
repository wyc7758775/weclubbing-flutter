/// create by 韦斌 on 2021/10/18 17:43
/// 说明: 支付api
class PayApi {
  /// 获取交换申请待审核列表
  static String getApplyList = "/remote/biz/clerkusermerchantrel/getApplyList";

  /// 获取收藏夹,通讯录中的行业类别
  static String getTagCodeList =
      "/remote/biz/clerkusermerchantrel/getTagCodeByUserId";

  /// 获取我的名片收藏列表
  static String getClerkBook = "/remote/biz/clerkusermerchantrel/getClerkBook";
}
