import 'package:com_weclubbing_vicpalm/routes/user/controllers/bank_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/payment_password_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

///
class ProfitBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<ProfitController>(() => ProfitController());
    Get.lazyPut<BankCardController>(() => BankCardController());
    Get.lazyPut<PaymentPasswordController>(() => PaymentPasswordController());
  }
}
