/// 搜索模块api
class SearchApi {
  /// 搜索名片(自己的和收藏的)与房间
  static String getAddressBookSearchUrl =
      "/remote/biz/clerkusermerchantrel/getClerkSituationSearch";

  /// 获取名片的商家列表
  static String getClerkMerchantUrl = "/cloud/clerk/group/getClerkMerchant";

  /// 删除关联关系
  static String delMerchantClerkUrl =
      "/cloud/clerk/group/deleteByMerchantCodes";

  /// 新增关联关系
  static String addMerchantClerkUrl = "/cloud/clerk/group/add";
}
