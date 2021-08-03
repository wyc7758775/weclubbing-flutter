import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_tab_first_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/im_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_storage/controllers/controller.dart';

/// 绑定
class HomeBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.put(UserController());
    Get.put(SignController());
    Get.put(HomeController());
    Get.put(WBStorageController());
    Get.put(IMController());
    Get.lazyPut<HomeTabFirstController>(() => HomeTabFirstController());
    Get.lazyPut<ShoppingCartController>(() => ShoppingCartController());
  }
}
