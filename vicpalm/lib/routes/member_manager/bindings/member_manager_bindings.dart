import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/controller/member_manager_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/setting/controller/setting_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class MemberManagerPageBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<MemberManagerController>(() {
      return MemberManagerController();
    });
  }
}