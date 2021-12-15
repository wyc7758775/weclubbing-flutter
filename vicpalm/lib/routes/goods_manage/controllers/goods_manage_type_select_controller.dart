import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/goods_play_type.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';

///
class GoodsManageTypeSelectController extends GetxController
    with GoodsManageService {

  /// 构造函数初始化
  GoodsManageTypeSelectController();

  /// 当前正在发布的商品类型
  EventType eventType = EventType.orginal;

  /// 当前使用场景
  GoodsPublishSceneType sceneType = GoodsPublishSceneType.eventNew;

  /// 是否发布虚拟商品
  bool isVirtual = false;

  /// 商品发布/编辑场景 数组列举
  final List<GoodsPublishSceneType> _eventSceneList = [
    GoodsPublishSceneType.eventNew,
    GoodsPublishSceneType.eventEdit,
    GoodsPublishSceneType.productEventNew
  ];

  ///
  final Map<EventType, String> titles = {
    EventType.orginal: GoodsManageCopywriting.orginalText,
    EventType.universalRebate: GoodsManageCopywriting.universalRebateText,
    EventType.inreward: GoodsManageCopywriting.inrewardText
  };

  ///
  final Map<EventType, String> subNames = {
    EventType.orginal: GoodsManageCopywriting.originalSubhead,
    EventType.universalRebate: GoodsManageCopywriting.universalRebateSubhead,
    EventType.inreward: GoodsManageCopywriting.inrewardSubhead
  };

  ///
  final Map<EventType, String> tags = {
    EventType.orginal: GoodsManageCopywriting.publicDomainTraffic,
    EventType.universalRebate: GoodsManageCopywriting.publicDomainTraffic,
    EventType.inreward: '${GoodsManageCopywriting.privateTraffic}+直播'
  };

  ///
  final Map<EventType, Object> tagsColors = {
    EventType.orginal: DSColors.black6,
    EventType.universalRebate: DSColors.black6,
    EventType.inreward: DSColors.color_FF6300
  };

  ///
  final Map<EventType, Object> titleColors = {
    EventType.orginal: DSColors.color_F8CA93,
    EventType.universalRebate: DSColors.blue,
    EventType.inreward: DSColors.color_FF6300
  };

  /// 方法初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 新增商品路由跳转
  void eventNewNavRoutes(bool isVirtual) {
    Get.toNamed<dynamic>(GoodsManagePageKeys.goodsPlayTypeSelect);
    sceneType = GoodsPublishSceneType.eventNew;
    isVirtual = isVirtual;
  }

  /// 货源发布商品路由跳转
  void productEventNewNavRoutes(bool isVirtual) {
    Get.toNamed<dynamic>(GoodsManagePageKeys.goodsPlayTypeSelect);
    sceneType = GoodsPublishSceneType.productEventNew;
    isVirtual = isVirtual;
  }

  /// 商品玩法选择路由跳转
  /// 商品类型
  void eventTypeSelectNavRoutes(EventType key) {
    Get.toNamed<dynamic>(GoodsManagePageKeys.goodsForm);
    eventType = key;
  }

  /// 是否是商品发布/编辑场景
  bool isEventScene() {
    return _eventSceneList.contains(sceneType);
  }
}
