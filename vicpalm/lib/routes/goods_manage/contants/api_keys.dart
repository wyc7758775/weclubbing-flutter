/// 接口字段集
class GoodsManageApiKeys {
  /// 商品分类列表
  static const String getEventTypes = '/order/eventType/getEventTypes';

  /// 货源分类列表
  static const String getProductTypes = '/order/eventType/getProductTypes';

  /// 货源代理行业分类列表
  static const String getTagList = '/order/product/agent/tagList';

  /// 自卖/代理商品列表
  static const String getFastEventStorePage = '/order/fastevent/storePage';

  /// 货源代理列表
  static const String getProductAgentMyPage = '/order/product/agent/myPage';

  /// 货源列表
  static const String getProductStorePage = '/order/product/storePage';

  /// 商品上下架
  static const String eventUpdateStatus = '/order/event/updateStatus';

  /// 原价商品删除
  static const String originalEventCancel = '/order/originalevent/cancelEvent';

  /// 全民赚佣商品删除
  static const String rebateEventCancel = '/order/rebateevent/cancelEvent';

  /// 名片商城商品删除
  static const String internalRewardEventCancel = '/order/internalrewardevent/cancelEvent';

  /// 取消货源代理
  static const String productCancelAgent = '/order/product/agent/cancelAgent';

  /// 货源上下架
  static const String productSetOpenAndClose = '/order/product/setOpenAndClose';

  /// 货源删除
  static const String productCancel = '/order/product/cancelProduct';

  /// 365是否能发布商品
  static const String check365AllowPushEvent = '/order/fastevent/check365AllowPushEvent';

  /// 发布原价商品
  static const String newSkuOriginalEvent = '/order/originalevent/newSkuEventNotCharge';

  /// 发布全民赚佣商品
  static const String newSkuRebateEvent = '/order/rebateevent/newSkuEventNotCharge';

  /// 发布名片商城商品
  static const String newSkuInternalRewardEvent = '/order/internalrewardevent/newSkuEventNotCharge';

  /// 获取规格清单
  static const String specList = '/order/spec/list';
}
