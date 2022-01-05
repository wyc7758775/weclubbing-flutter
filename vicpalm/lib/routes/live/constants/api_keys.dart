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

  /// 主播端预播管理
  static const String getRecordingPrecast = "/im/recording/precast/page";

  /// 主播端修改标题与图片
  static const String postUpdateChatroomInfo =
      "/im/chatroom/updateChatroomInfo";

  /// 商家已发布商品类型
  static const String getEventTypeList = '/order/eventType/getEventTypes';

  /// 直播间商品
  static const String getInrewardPage = "/order/fastevent/inrewardPage";

  /// 获取直播详情
  static const String getDetails = "/im/recording/history/page";

  /// 关联企业名片列表
  static const String merchantClerkList =
      "/order/product/agent/relationMerchantClerkList";

  /// 获取商品分类列表
  static const String eventTypes = "/order/eventType/getEventTypes";

  /// 获取名片商城
  static const String eventList = "/order/fastevent/inrewardPage";

  /// 获取直播资料库
  static const String getLivePushFileList =
      "/remote/biz/user/folder/get/files/by/fileStatus";

  /// 主播端录播视频管理
  static const String getRecordingHistory = "/im/recording/history/page";

  /// 获取企业的关注人数
  static const String getCounts =
      "/order/biz/usermerchantrel/countByMerchantCode";

  /// 获取直播间账户信息列表
  static const String getLiveUserSettlements =
      "/remote/fastSettlement/userSettlements";

  /// 设置房间私有（公有）属性
  static const String setChatroomPrivate = "/im/chatroom/setChatroomPrivate";

  /// 录制模板列表
  static const String getRecordingTemplateList = "/im/recording/template/list";

  /// 开启录制任务
  static const String startRecordingTask = "/im/recording/task/start";

  /// 停止录制任务
  static const String stopRecordingTask = "/im/recording/task/stop";

  ///  红包列表
  static const String giftList = "/remote/gift/giftList";

  ///  主播端-新增预播
  static const String postAddPrecastInsert = "/im/recording/precast/insert";

  ///  主播端-编辑预播
  static const String postEditorPrecastUpdate = "/im/recording/precast/update";

  ///  主播端-删除预播
  static const String postDeletePrecastUpdate = "/im/recording/precast/del";

  ///  获取直播间人数
  static const String getLivePeopleCount =
      "/im/chatroom/chatroomAffiliationsCount";

  ///  主播端-编辑录播封面与标题
  static const String getLiveRecordingFile = "/im/recording/history/updateFile";

  ///  主播端-删除录播
  static const String postLiveRecordingDelete = "/im/recording/history/del";

  ///  主播端-设置播放源
  static const String postLiveRecordingSetPlay =
      "/im/recording/history/setPlay";

  ///  主播端-停止播放源
  static const String postLiveRecordingStopPlay =
      "/im/recording/history/stopPlay";

  /// 企业详情
  static const String merchantInfo = '/remote/merchant/info';
}
