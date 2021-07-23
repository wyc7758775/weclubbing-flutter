import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/template/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class TemplateBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<TemplateController>(() {
      return TemplateController();
    });
    Get.lazyPut<ShoppingCartController>(() => ShoppingCartController());
    Get.lazyPut<SignController>(() => SignController());
    Get.lazyPut<UserController>(() => UserController());
  }
}
