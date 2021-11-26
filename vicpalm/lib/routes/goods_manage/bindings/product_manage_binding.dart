import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/product_manage_controler.dart';

/// 绑定
class ProductManageBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<ProductManageController>(() => ProductManageController());
  }
}
