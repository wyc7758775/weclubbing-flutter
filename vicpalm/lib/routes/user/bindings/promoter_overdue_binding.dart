import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promoter_overdue_controller.dart';

/// 绑定
class PromoterOverdueBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<PromoterOverdueController>(() => PromoterOverdueController());
  }
}
