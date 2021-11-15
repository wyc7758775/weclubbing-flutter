/// 接口字段集
class HomeApiKeys {
  /// 首页广告列表
  static const String getAdvertList = '/remote/advert';

  /// 首页推荐企业列表
  static const String getRecommendMerchantList =
      '/remote/biz/recommend/merchant/list/filter';

  /// 首页商品列表接口请求参数
  static const String getProductList = '/order/fastevent/homePage';

  /// 推荐好物列表
  static const String getRecommendProductList =
      '/order/fastevent/fastevent/specialPage';

  /// 直播间列表
  static const String getChatroomList = '/im/chatroom/merchant/list';

  /// create by 韦斌 on 2021/11/9 21:03
  /// 说明: 热门搜索关键字
  static const String getHistoryUrl = "/remote/searchHistory/hotList";

  /// create by 韦斌 on 2021/11/8 17:00
  /// 说明: 商家列表
  static const String getMerchantListUrl = "/remote/merchant/list";

  /// create by 韦斌 on 2021/11/8 16:58
  /// 说明: 商家动态接口
  static const String getMerchantNewsPageUrl =
      "/remote/biz/user/merchant/news/page";
}
