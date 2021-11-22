import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/logistics_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_after_action_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_batch_pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_consignment_check_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_detail_after_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_status_controller.dart';

///
class OrderListBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<OrderController>(() => OrderController());
    Get.lazyPut<LogisticsController>(() => LogisticsController());
    Get.lazyPut<OrderItemController>(() => OrderItemController());
    Get.lazyPut<OrderBatchPayController>(() => OrderBatchPayController());
    Get.lazyPut<OrderConsignmentCheck>(() => OrderConsignmentCheck());
    Get.lazyPut<OrderAfterController>(() => OrderAfterController());
    Get.lazyPut<OrderBatchPayController>(() => OrderBatchPayController());
    Get.lazyPut<OrderDetailAfterController>(() => OrderDetailAfterController());
  }
}
