/// 接口字段集
class LiveApiKeys {
  ///  获取拉流地址
  static const String getPullUrl = "/im/chatroom/getPullUrl";

  ///  聊天室详情
  static const String chatroomInfo = "/im/chatroom/chatroomInfo";

  ///  是否关注商家
  static const String isLike = "/order/favorites/storeFavoritesCount";

  /// 主播端
  /// 创建聊天室
  static const String postCreateChatroom = "/im/chatroom/createChatroom";

  /// 推流地址
  static const String getPushUrl = "/im/chatroom/getPushUrl";

  /// 获取直播详情
  static const String getDetails = "/im/recording/history/page";

  /// 关联企业名片列表
  static const String merchantClerkList =
      "/order/product/agent/relationMerchantClerkList";

  /// 获取掌创推荐商品分类列表
  static const String eventTypes = "/order/eventType/getEventTypes";
}
