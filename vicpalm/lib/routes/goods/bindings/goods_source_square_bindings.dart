import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_source_square_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';

///
class GoodsSourceSquareBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<GoodsSourceSquareController>(
        () => GoodsSourceSquareController());
  }
}
