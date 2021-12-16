import 'package:com_weclubbing_vicpalm/routes/user/controllers/apply_promote_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

/// 成为推广人
class ApplyPromoteBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<ApplyPromoteController>(() => ApplyPromoteController());
  }
}
