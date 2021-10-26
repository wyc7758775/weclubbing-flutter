import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/base/controllers/controller.dart';

///
class BaseBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<BaseController>(() {
      return BaseController();
    });
  }
}
