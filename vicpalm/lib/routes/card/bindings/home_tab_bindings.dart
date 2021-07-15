import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/card/controllers/card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/home_tab_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/my_card_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class HomeTabBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<HomeTabController>(() {
      return HomeTabController();
    });
  }
}
