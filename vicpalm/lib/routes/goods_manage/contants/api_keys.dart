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

  /// 编辑商品信息
  static const String updateEventInfo = '/order/productevent/updateEventInfo';

  /// 原价，编辑商品sku,商品货源一起改
  static const String originalUpdatePriceEventProduct = '/order/originalevent/updatePriceEventProduct';

  /// 全民赚佣，编辑商品sku,商品货源一起改
  static const String rebateUpdatePriceEventProduct = '/order/rebateevent/updatePriceEventProduct';

  /// 名片商城，编辑商品sku,商品货源一起改
  static const String internalUpdatePriceEventProduct = '/order/internalrewardevent/updatePriceEventProduct';

  /// 原价，编辑商品sku
  static const String originalUpdatePrice = '/order/originalevent/updatePrice';

  /// 全民赚佣，编辑商品sku
  static const String rebateUpdatePrice = '/order/rebateevent/updatePrice';

  /// 名片商城，编辑商品sku
  static const String internalUpdatePrice = '/order/internalrewardevent/updatePrice';

  /// 新增代理货源
  static const String newAgentProduct = '/order/product/newAgentProduct';

  /// 编辑货源信息
  static const String updateProductInfo = '/order/product/updateProductInfo';

  /// 编辑货源库存
  static const String updateProductStock = '/order/product/updateStock';

  /// 编辑货源价格
  static const String updateProductPrice = '/order/product/updatePrice';

  ///（接口多得不想写备注了）
  /// 货源发商品，代理，原价
  static const String newAgentSkuEventOriginal = '/order/originalevent/newAgentSkuEventNotCharge';
  /// 货源发商品，代理，全民赚佣
  static const String newAgentSkuEventRebate = '/order/rebateevent/newAgentSkuEventNotCharge';
  /// 货源发商品，代理，名片商城
  static const String newAgentSkuEventInternal = '/order/internalrewardevent/newAgentSkuEventNotCharge';

  /// 货源发商品，原价
  static const String newSkuEventOriginal = '/order/originalevent/newSkuEventNotCharge';
  /// 货源发商品，全民赚佣
  static const String newSkuEventRebate = '/order/rebateevent/newSkuEventNotCharge';
  /// 货源发商品，名片商城
  static const String newSkuEventInternal = '/order/internalrewardevent/newSkuEventNotCharge';

  /// 修改货源运费模板，商品编辑时调用
  static const String updateProductLogisticTemp = '/order/product/updateProductLogistictemp';
}
