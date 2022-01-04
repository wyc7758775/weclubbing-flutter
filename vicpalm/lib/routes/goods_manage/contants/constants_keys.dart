import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';

import 'goods_play_type.dart';

/// 常量
class GoodsManageConstantsKeys {

  /// 商品发布/编辑场景 数组列举
  static List<GoodsPublishSceneType> eventSceneList = [
    GoodsPublishSceneType.eventNew,
    GoodsPublishSceneType.eventEdit,
    GoodsPublishSceneType.productEventNew
  ];

  /// 商品/货源编辑场景 数组列举
  static List<GoodsPublishSceneType> editSceneList = [
    GoodsPublishSceneType.productEdit,
    GoodsPublishSceneType.eventEdit,
  ];

  /// 货源发布/编辑场景 数组列举
  static List<GoodsPublishSceneType> productSceneList = [
    GoodsPublishSceneType.productNew,
    GoodsPublishSceneType.productEdit,
  ];

  ///
  static Map<EventType, String> titles = {
    EventType.orginal: GoodsManageCopywriting.orginalText,
    EventType.universalRebate: GoodsManageCopywriting.universalRebateText,
    EventType.inreward: GoodsManageCopywriting.inrewardText
  };

  ///
  static Map<String, String> virtualProductTypeCodeNames = {
    "virtual": "虚拟商品",
    "deposit": "定金商品",
  };

  ///
  static Map<EventType, String> subNames = {
    EventType.orginal: GoodsManageCopywriting.originalSubhead,
    EventType.universalRebate: GoodsManageCopywriting.universalRebateSubhead,
    EventType.inreward: GoodsManageCopywriting.inrewardSubhead
  };

  ///
  static Map<EventType, String> tags = {
    EventType.orginal: GoodsManageCopywriting.publicDomainTraffic,
    EventType.universalRebate: GoodsManageCopywriting.publicDomainTraffic,
    EventType.inreward: '${GoodsManageCopywriting.privateTraffic}+直播'
  };

  ///
  static Map<EventType, Object> tagsColors = {
    EventType.orginal: DSColors.black6,
    EventType.universalRebate: DSColors.black6,
    EventType.inreward: DSColors.color_FF6300
  };

  ///
  static Map<EventType, Object> titleColors = {
    EventType.orginal: DSColors.color_F8CA93,
    EventType.universalRebate: DSColors.blue,
    EventType.inreward: DSColors.color_FF6300
  };

  /// 实体商品typeCode
  static List<String> typeCodeEntityList = [
    'logistics',
    'service',
    'baking'
  ];

  /// 虚拟商品typeCode
  static List<String> typeCodeVirtualList = [
    "virtual",
    "deposit",
  ];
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