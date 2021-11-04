import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/edit_address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_submit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/pay_success_controller.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

///
class SubmitOrderBindings implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<PaySuccessController>(() => PaySuccessController());
    Get.lazyPut<GoodsSubmitController>(() => GoodsSubmitController());
    Get.lazyPut<EditAddressController>(() => EditAddressController());
  }
}
