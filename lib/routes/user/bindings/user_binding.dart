import 'package:weclubbing/commons/get_x/get_x.dart';

import 'package:weclubbing/routes/user/controllers/User_controller.dart';

/// 绑定
class UserBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<UserController>(() => UserController());
  }
}
