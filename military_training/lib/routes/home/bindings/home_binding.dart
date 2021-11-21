import 'package:military_training/commons/get_x/get_x.dart';
import 'package:military_training/routes/home/controllers/home_controller.dart';
import 'package:military_training/routes/sign/controllers/sign_controller.dart';

/// 绑定
class HomeBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.put(SignController(), permanent: true);
    Get.put(HomeController(), permanent: true);
  }
}
