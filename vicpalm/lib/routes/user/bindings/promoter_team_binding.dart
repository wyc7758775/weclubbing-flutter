import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promoter_team_controller.dart';

/// 绑定
class PromoterTeamBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<PromoterTeamController>(() => PromoterTeamController());
  }
}
