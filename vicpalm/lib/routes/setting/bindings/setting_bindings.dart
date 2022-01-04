import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/authentication_center_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/setting_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/setting_password_controller.dart';

/// 绑定类
class SettingBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<SettingController>(() => SettingController());
  }
}

/// 绑定类
class SettingPasswordBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<SettingPasswordController>(() => SettingPasswordController());
  }
}

/// 绑定类
class SettingAuthenticationCenterBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<SettingAuthenticationCenterController>(
        () => SettingAuthenticationCenterController());
  }
}
