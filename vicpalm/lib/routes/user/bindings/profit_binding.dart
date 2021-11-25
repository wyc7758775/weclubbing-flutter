import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_batch_pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/bank_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

///
class ProfitBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<ProfitController>(() => ProfitController());
    Get.lazyPut<BankCardController>(() => BankCardController());
    Get.lazyPut<PromoteController>(() => PromoteController());
    Get.lazyPut<OrderController>(() => OrderController());
    Get.lazyPut<CompanyController>(() => CompanyController());
    Get.lazyPut<OrderBatchPayController>(() => OrderBatchPayController());
  }
}
