import 'package:weclubbing/commons/get_x/get_x.dart';

import 'package:weclubbing/routes/home/controllers/home_controller.dart';

import 'package:weclubbing/routes/sign/controllers/sign_controller.dart';

import 'package:weclubbing/routes/user/controllers/user_controller.dart';

/// 绑定
class HomeBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<SignController>(() => SignController());
    Get.lazyPut<UserController>(() => UserController());
  }
}
