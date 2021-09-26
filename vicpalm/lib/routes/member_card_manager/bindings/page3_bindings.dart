import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/page3_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class Page3Binding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<Page3Controller>(() {
      return Page3Controller();
    });
  }
}