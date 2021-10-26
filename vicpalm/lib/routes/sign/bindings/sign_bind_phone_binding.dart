import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_bind_phone_controller.dart';

/// 绑定类
class SignBindPhoneBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<SignBindPhoneController>(() => SignBindPhoneController());
  }
}
