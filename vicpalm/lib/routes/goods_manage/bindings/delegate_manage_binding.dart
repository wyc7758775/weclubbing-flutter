import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/delegate_manage_controller.dart';

/// 绑定
class DelegateManageBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<DelegateManageController>(() => DelegateManageController());
  }
}
