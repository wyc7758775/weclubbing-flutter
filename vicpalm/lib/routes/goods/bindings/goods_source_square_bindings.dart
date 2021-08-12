import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_source_square_controller.dart';

///
class GoodsSourceSquareBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<GoodsSourceSquareController>(
        () => GoodsSourceSquareController());
  }
}
