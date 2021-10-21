/// 接口地址
class MerchantApi {
  /// 动态详情
  static const String newInfo = '/remote/biz/user/merchant/news/info';

  /// 企业详情
  static const String merchantInfo = '/remote/merchant/info';

  /// 企业热度
  static const String merchantHot = '/remote/biz/user/merchant/hot';

  /// 企业货源列表
  static const String sourceList = '/order/product/page';

  /// 企业房产项目列表
  static const String estateList = '/order/estate/list';

  ///  资料库-商家全部文件列表
  static const String allFolder = '/remote/biz/user/folder/all/file/list';

  /// 获取企业购买的服务列表
  static const String serviceList =
      '/remote/biz/user/merchant/pay/service/list/merchant';

  /// 获取业务经理/事业合伙人团队成员人数
  static const String elitesCount =
      '/remote/biz/user/merchant/clerk/mine/countByParentUserIdAndCode';

  /// 智控 展示数据
  static const String showData = '/remote/biz/user/merchant/branch/data/show';

  /// 智控 企业列表（包含总店和分店）
  static const String merchantList =
      '/remote/biz/user/merchant/branch/list/all';

  /// 检查该用户是否可在该商家首页签到
  static const String signInCheckStatus =
      '/cloud/vip/system/vip/system/signInCheckStatus';

  /// 用户在商家首页签到
  static const String signIn = '/cloud/vip/system/vip/system/signInCheckStatus';
}
