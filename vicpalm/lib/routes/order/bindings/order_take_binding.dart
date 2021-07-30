import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_make_controller.dart';

///
class OrderTakeBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<OrderMakeController>(() => OrderMakeController());
    Get.lazyPut<AddressController>(() => AddressController());
  }
}
