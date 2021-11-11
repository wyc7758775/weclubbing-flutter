import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/proxy_details_controller.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

///
class ProxyDetailsBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<ProxyDetailsController>(() => ProxyDetailsController());
  }
}
