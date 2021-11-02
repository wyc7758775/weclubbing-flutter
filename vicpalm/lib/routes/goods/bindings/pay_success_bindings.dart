import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/pay_success_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/submit_order_controller.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

///
class PaySuccessBindings implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<SubmitOrderController>(() => SubmitOrderController());
    Get.lazyPut<PaySuccessController>(() => PaySuccessController());
  }
}
