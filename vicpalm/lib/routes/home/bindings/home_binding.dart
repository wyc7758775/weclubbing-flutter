import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/im_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/red_point/controllers/red_point_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/controllers/share_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_storage/controllers/controller.dart';

/// 绑定
class HomeBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.put(SignController(), permanent: true);
    Get.put(UserController(), permanent: true);
    Get.put(HomeController(), permanent: true);
    Get.put(IMController(), permanent: true);
    Get.put(ShoppingCartController(), permanent: true);
    Get.put(VideoPlazaController(), permanent: true);
    Get.put(WBStorageController(), permanent: true);
    Get.put(WBSocketController(), permanent: true);
    Get.put(PayController(), permanent: true);
    Get.put(RedPointController(), permanent: true);
    Get.put(ShareController(), permanent: true);
  }
}
