import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/settle_in_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/upgrade_renew_controller.dart';

/// 绑定类
class SettleInBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<SettleInController>(() => SettleInController());
    Get.lazyPut<UpgradeRenewController>(() => UpgradeRenewController());
  }
}
