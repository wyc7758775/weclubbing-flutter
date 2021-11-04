import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/authentication_center_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';


/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class AuthenticCenterBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<AuthenticCenterController>(() {
      return AuthenticCenterController();
    });
    Get.lazyPut<ProfitController>(() => ProfitController());
  }
}