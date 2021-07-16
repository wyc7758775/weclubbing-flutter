import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/psw_change_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/retrieve_psw_controller.dart';


/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class RetrievePswPageBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<RetrievePswController>(() {
      return RetrievePswController();
    });
  }
}