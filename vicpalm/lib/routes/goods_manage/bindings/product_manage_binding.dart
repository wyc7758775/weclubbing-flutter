import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/category_select_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_sku_custom_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_type_select_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/product_manage_controler.dart';

/// 绑定
class ProductManageBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<ProductManageController>(() => ProductManageController());
    Get.lazyPut<GoodsManageTypeSelectController>(
            () => GoodsManageTypeSelectController());
    Get.lazyPut<GoodsFormController>(() => GoodsFormController());
    Get.lazyPut<CategorySelectController>(() => CategorySelectController());
    Get.lazyPut<GoodsFormSkuCustomController>(
            () => GoodsFormSkuCustomController());
  }
}
