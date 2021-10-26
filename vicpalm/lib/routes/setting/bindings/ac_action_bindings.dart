import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/ac_action_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/apple_ac_controller.dart';


/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class AcActionBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<AcActionController>(() {
      return AcActionController();
    });
  }
}