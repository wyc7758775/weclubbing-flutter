/// create by 韦斌 on 2021/9/28 09:34
/// 说明: 通讯录api
class AddressBookApi {
  /// 获取交换申请待审核列表
  static String getApplyList = "/remote/biz/clerkusermerchantrel/getApplyList";

  /// 同意或者拒绝交换名片
  static String handleExchangeClerkUrl =
      "/remote/biz/clerkusermerchantrel/handleExchangeClerk";

  /// 获取收藏夹,通讯录中的行业类别
  static String getTagCodeList =
      "/remote/biz/clerkusermerchantrel/getTagCodeByUserId";

  /// 获取我的名片收藏列表
  static String getClerkBook = "/remote/biz/clerkusermerchantrel/getClerkBook";

  /// 获取临时名片列表
  static String getTemporaryClerkListUrl = "/cloud/clerk/form/queryAllByLimit";

  /// 编辑临时名片的消息
  static String updateTemporaryClerkUrl = "/cloud/clerk/form/edit";

  /// 生成新的名片
  static String addTemporaryClerkUrl = "/cloud/clerk/form/add";

  /// 删除名片
  static String deleteTemporaryClerkUrl = "/cloud/clerk/form/deleteByIds";

  /// 校验手机号
  static String checkHasPhoneUrl = "/cloud/clerk/form/checkCount";
}
