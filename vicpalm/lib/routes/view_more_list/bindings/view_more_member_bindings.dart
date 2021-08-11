import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/apple_ac_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/controller/view_more_member_controller.dart';


/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class ViewMoreMemberBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<ViewMoreMemberController>(() {
      return ViewMoreMemberController();
    });
  }
}