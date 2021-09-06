import 'package:com_weclubbing_vicpalm/routes/user/controllers/bonus_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

///
class BonusBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<BonusController>(() => BonusController());
  }
}
