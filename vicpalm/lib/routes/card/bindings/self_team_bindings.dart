import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/self_team/self_team_controller.dart';

/// 绑定类
class SelfTeamBindings implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<SelfTeamController>(() {
      return SelfTeamController();
    });
  }
}
