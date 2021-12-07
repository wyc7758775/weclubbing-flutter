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
  late EventType eventType;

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

  /// 路由跳转
  void navRoutes(EventType key) {
    Get.toNamed<dynamic>(GoodsManagePageKeys.goodsForm);
    eventType = key;
  }
}
