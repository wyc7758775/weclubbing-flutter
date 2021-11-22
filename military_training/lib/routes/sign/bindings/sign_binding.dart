import 'package:military_training/commons/get_x/get_x.dart';

import 'package:military_training/routes/sign/controllers/sign_controller.dart';

/// 绑定类
class SignBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<SignController>(() => SignController());
  }
}
