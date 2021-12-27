import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_password_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/utils/mixin.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class SettingPasswordController extends GetxController
    with SettingPasswordService, SignMixinUtil {
  /// 构造
  SettingPasswordController();

  /// 登录控制器
  final signController = Get.find<SignController>();

  /// 用户控制器
  final userController = Get.find<UserController>();

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
  }

  /// 修改密码
  Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
    required String newPassword2,
  }) async {
    if (!checkPassword(oldPassword) ||
        !checkPassword(newPassword) ||
        !checkPassword(newPassword2)) {
      return false;
    }
    if (oldPassword == newPassword) {
      DSToast.show(text: '新密码与旧密码一致');
      return false;
    }
    if (newPassword != newPassword2) {
      DSToast.show(text: '新密码与确认密码不一致');
      return false;
    }
    final _cancelToast = DSToast.show(type: DSToastType.loading);
    final _result = await changePasswordService(
      oldPassword: oldPassword,
      newPassword: newPassword,
    );
    await _cancelToast();
    final _success = _result?.success ?? false;
    await signController.signOut();
    DSToast.show(
      text: _success ? '修改密码成功，请重新登录' : (_result?.message ?? '修改密码失败'),
      multiline: true,
    );
    return _success;
  }
}
