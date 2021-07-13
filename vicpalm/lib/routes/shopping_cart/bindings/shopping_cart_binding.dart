import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/shopping_cart/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

///绑定
class ShoppingCartBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShoppingCartController>(() => ShoppingCartController());
    Get.lazyPut<SignController>(() => SignController());
    Get.lazyPut<UserController>(() => UserController());
  }
}
