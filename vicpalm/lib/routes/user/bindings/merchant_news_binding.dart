import 'package:com_weclubbing_vicpalm/routes/user/controllers/merchant_news_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

///
class MerchantNewsBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<MerchantNewsController>(() => MerchantNewsController());
  }
}
