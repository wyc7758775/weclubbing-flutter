import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/step_info_controller.dart';

/// 绑定类
class StepInfoBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<StepInfoController>(() => StepInfoController());
  }
}
