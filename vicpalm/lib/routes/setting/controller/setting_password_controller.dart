import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_password_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/utils/mixin.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 设置支付密码步骤
enum SettingChangePayPasswordStep {
  /// 验证支付密码
  checkPassword,

  /// 设置新支付密码
  setPassword,

  /// 设置新支付密码
  setPassword2,
}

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
    _payPasswordController = TextEditingController();
    _newPayPasswordController = TextEditingController();
    _newPayPasswordController2 = TextEditingController();
    _initChangePayPasswordStep();
  }

  @override
  void onClose() {
    super.onClose();
    _payPasswordController?.dispose();
    _payPasswordController = null;
    _newPayPasswordController?.dispose();
    _newPayPasswordController = null;
    _newPayPasswordController2?.dispose();
    _newPayPasswordController2 = null;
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

  /// 支付密码长度
  final _payPasswordLength = 6;

  /// 设置支付密码步骤
  SettingChangePayPasswordStep get changePayPasswordStep =>
      _changePayPasswordStep.value;
  final _changePayPasswordStep = SettingChangePayPasswordStep.checkPassword.obs;

  /// 初始化设置支付密码步骤
  void _initChangePayPasswordStep() {
    if (userController.havePin) {}
    _changePayPasswordStep(userController.havePin
        ? SettingChangePayPasswordStep.checkPassword
        : SettingChangePayPasswordStep.setPassword);
  }

  bool _nextChangePayPasswordStepLock = false;

  /// 下一步支付密码步骤
  Future<void> nextChangePayPasswordStep(String value) async {
    if (_nextChangePayPasswordStepLock || value.length != _payPasswordLength) {
      return;
    }
    _nextChangePayPasswordStepLock = true;
    switch (changePayPasswordStep) {
      case SettingChangePayPasswordStep.checkPassword:
        final _success = await checkPayPassword();
        if (_success) {
          _changePayPasswordStep(SettingChangePayPasswordStep.setPassword);
        } else {
          payPasswordController.clear();
        }
        break;
      case SettingChangePayPasswordStep.setPassword:
        _changePayPasswordStep(SettingChangePayPasswordStep.setPassword2);
        break;
      case SettingChangePayPasswordStep.setPassword2:
        if (newPayPasswordController.text == newPayPasswordController2.text) {
          await changePayPassword();
        } else {
          DSToast.show(text: '两次新密码不一致');
        }
        break;
    }
    _nextChangePayPasswordStepLock = false;
  }

  /// 重新输入新密码
  void resetNewPayPassword() {
    newPayPasswordController.clear();
    newPayPasswordController2.clear();
    _changePayPasswordStep(SettingChangePayPasswordStep.setPassword);
  }

  /// 支付密码控制器
  TextEditingController get payPasswordController => _payPasswordController!;
  TextEditingController? _payPasswordController;

  /// 新支付密码控制器
  TextEditingController get newPayPasswordController =>
      _newPayPasswordController!;
  TextEditingController? _newPayPasswordController;

  /// 新支付密码控制器
  TextEditingController get newPayPasswordController2 =>
      _newPayPasswordController2!;
  TextEditingController? _newPayPasswordController2;

  /// 修改支付密码
  Future<bool> checkPayPassword() async {
    final _cancelToast = DSToast.show(type: DSToastType.loading);
    final _result = await checkPayPasswordService(
      pin: payPasswordController.text,
    );
    await _cancelToast();
    if (_result != null &&
        _result.success &&
        _result.data != null &&
        _result.data!) {
      return true;
    }
    DSToast.show(text: _result?.message ?? '验证失败');
    return false;
  }

  /// 修改支付密码
  Future<void> changePayPassword() async {
    final _cancelToast = DSToast.show(type: DSToastType.loading);
    final _result = await changePayPasswordService(
      oldPin: payPasswordController.text,
      newPin: newPayPasswordController.text,
    );
    await _cancelToast();
    if (_result != null && _result.success) {
      DSToast.show(text: '设置成功');
      Get.back<void>();
      return;
    }
    resetNewPayPassword();
    DSToast.show(text: _result?.message ?? '设置失败');
  }
}
