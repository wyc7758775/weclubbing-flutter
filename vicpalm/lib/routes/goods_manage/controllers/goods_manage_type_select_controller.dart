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

  /// 当前使用场景
  GoodsPublishSceneType sceneType = GoodsPublishSceneType.eventNew;

  /// 是否发布虚拟商品
  bool isVirtual = false;

  /// 方法初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 商品玩法选择路由跳转
  /// 商品类型
  void eventTypeSelectNavRoutes(EventType key) {
    Get.toNamed<dynamic>(GoodsManagePageKeys.goodsForm, arguments: {
      'sceneType': GoodsPublishSceneType.eventNew,
      'eventType': key,
      'isVirtual': true
    });
  }
}
