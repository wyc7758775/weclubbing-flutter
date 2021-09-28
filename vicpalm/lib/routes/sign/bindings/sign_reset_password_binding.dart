import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_reset_password_controller.dart';

/// 绑定类
class SignResetPasswordBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<SignResetPasswordController>(
        () => SignResetPasswordController());
  }
}
