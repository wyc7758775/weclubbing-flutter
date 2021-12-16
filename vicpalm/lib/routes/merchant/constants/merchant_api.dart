/// 接口地址
class MerchantApi {
  /// 动态详情
  static const String newInfo = '/remote/biz/user/merchant/news/info';

  /// 企业配置
  static const String merchantConfig =
      '/remote/biz/merchant/config/value/merchantConfig';

  ///  企业状态
  static const String merchantStatus = '/remote/merchant/status';

  /// 商家已发布动态类型
  static const String newsTypeList =
      '/remote/biz/user/merchant/news/published/type/list';

  /// 商家已发布动态列表
  static const String newsList = "/remote/biz/user/merchant/news/page";

  /// 商家已发布商品类型
  static const String eventTypeList = '/order/eventType/getEventTypes';

  ///  统计收藏该商家的人数
  static const String countByMerchantCode =
      '/remote/biz/usermerchantrel/countByMerchantCode';

  ///  企业主页商品列表
  static const String storeHomePage = '/order/fastevent/storeHomePage';

  /// 企业详情
  static const String merchantInfo = '/remote/merchant/info';

  /// 企业热度
  static const String merchantHot = '/remote/biz/user/merchant/hot';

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

  /// 智控地图数据
  static const String merchantMapData = "/remote/biz/user/merchant/branch/page";

  /// 获取企业行业图标数据
  static const String merchantChartData =
      "/remote/biz/user/merchant/branch/data/show";

  /// 这个接口很多地方都有用到，但是！这里只用于获取企业的主店经纬度
  static String merchantMainStore = '/remote/biz/merchant/config/value/list';

  /// 检查该用户是否可在该商家首页签到
  static const String signInCheckStatus =
      '/cloud/vip/system/vip/system/signInCheckStatus';

  /// 用户在商家首页签到
  static const String signIn = '/cloud/vip/system/vip/system/signIn';

  /// 企业合伙人动态列表
  static const String merchantPartnerNews =
      "/remote/biz/user/merchant/news/page/clerk";

  /// 根据支付Code获取 企业信息
  static const String merchantByPayCode = "/remote/merchant/byPayCode";

  /// 获取企业货源分类
  static const String merchantSourceTypeList =
      "/order/eventType/getProductTypes";

  /// 获取企业货源列表
  static const String merchantSourceList = "/order/product/page";

  /// 获取企业海报模板列表
  static const String merchantPostTemplate =
      "/remote/poster/template/list/group";

  /// 根据模板获取企业海报
  static const String merchantPostByTemplate = "/remote/poster/template/data";

  /// 获取企业分享商品列表
  static const String merchantGoods = "/order/fastevent/homePage";

  /// 获取名片商城分享商品列表
  static const String cardShopGoods = "/order/fastevent/inrewardPage";

  /// 商家动态在名片显示
  static const String merchantNewsClerk =
      "/remote/biz/user/merchant/news/clerk";

  /// 商家动态取消在名片显示
  static const String merchantNewsClerkCancel =
      "/remote/biz/user/merchant/news/clerk/cancel";

  ///  标杆商家
  static const String benchmarking =
      "/remote/biz/recommend/merchant/list/filter";
}
