import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_source_controller.dart';

///
class GoodsSourceDetailsBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<GoodsSourceDetailsController>(
        () => GoodsSourceDetailsController());
    Get.lazyPut<GoodsInfoController>(() => GoodsInfoController());
  }
}
