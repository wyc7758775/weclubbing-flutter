/// 常量
class GoodsManageConstantsKeys {
}

/// 列表类别
enum GoodsListType {
  /// 自卖
  shelf,

  /// 代理
  agent,

  /// 货源
  product
}

/// 商品（活动）类型
enum EventType {
  /// 原价商品
  orginal,

  /// 全民赚佣
  universalRebate,

  /// 名片商城
  inreward
}

/// 商品/货源发布场景类型
enum GoodsPublishSceneType {
  /// 新增商品
  eventNew,
  /// 商品编辑
  eventEdit,

  /// 新增货源
  productNew,
  /// 货源编辑
  productEdit,

  /// 使用货源发布商品
  productEventNew,
}

