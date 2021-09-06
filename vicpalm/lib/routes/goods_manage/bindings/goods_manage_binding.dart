import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_item_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_play_typeSelect_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_sku_custom_controller.dart';

/// 绑定
class GoodsManageBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<GoodsManageController>(() => GoodsManageController());
    Get.lazyPut<GoodsManageItemController>(() => GoodsManageItemController());
    Get.lazyPut<GoodsPlayTypeSelectControler>(
        () => GoodsPlayTypeSelectControler());
    Get.lazyPut<GoodsFormController>(() => GoodsFormController());
    Get.lazyPut<GoodsFormSkuCustomController>(
        () => GoodsFormSkuCustomController());
  }
}
