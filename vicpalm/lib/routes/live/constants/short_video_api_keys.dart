/// 接口字段集
class LiveShortVideoApiKeys {
  /// 获取短视频草稿信息
  static const String getShortVideoDraftInfo =
      "/remote/biz/video/getStoreDraftVideoInfo";

  /// 获取短视频列表
  static const String getShortVideoList = "/remote/biz/video/getBVideoList";

  /// 删除短视频草稿
  static const String removeShortVideoDraft = "/remote/biz/video/delete";

  /// 获取选择商品列表
  static const String getShortVideoGoodsList = '/order/fastevent/storePage';
}
