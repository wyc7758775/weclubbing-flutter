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
}
