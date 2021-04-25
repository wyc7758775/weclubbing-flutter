import 'package:weclubbing/commons/get_x/get_x.dart';

import 'package:weclubbing/routes/app/controllers/app_controller.dart';

/// 绑定
class AppBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<AppController>(() => AppController());
  }
}
