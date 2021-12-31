import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_password_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/utils/mixin.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 倒计时开始时间
DateTime? _countDownTime;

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
    if (_countDownTime != null) {
      final _countDownEndTime = _countDownTime!.add(_maxCountDownDuration);
      final _difference = (_countDownEndTime).difference(DateTime.now());
      if (_difference > Duration.zero) {
        _countDownDuration(_difference);
        _isCountDown(true);
      } else {
        _countDownDuration(_maxCountDownDuration);
      }
    }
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

  /// 是否发送验证码
  bool get resetPayPasswordIsSendPhoneCode =>
      _resetPayPasswordIsSendPhoneCode.value;
  final _resetPayPasswordIsSendPhoneCode = false.obs;

  /// 设置是否发送验证码
  set resetPayPasswordIsSendPhoneCode(bool value) =>
      _resetPayPasswordIsSendPhoneCode(value);

  /// 验证码
  String get resetPayPasswordPhoneCode => _resetPayPasswordPhoneCode.value;
  final _resetPayPasswordPhoneCode = ''.obs;

  /// 设置验证码
  set resetPayPasswordPhoneCode(String value) =>
      _resetPayPasswordPhoneCode(value);

  /// 密码
  String get resetPayPassword => _resetPayPassword.value;
  final _resetPayPassword = ''.obs;

  /// 设置密码
  set resetPayPassword(String value) => _resetPayPassword(value);

  /// 确认密码
  String get resetPayPassword2 => _resetPayPassword2.value;
  final _resetPayPassword2 = ''.obs;

  /// 设置确认密码
  set resetPayPassword2(String value) => _resetPayPassword2(value);

  /// 是否显示密码
  bool get resetPayPasswordVisible => _resetPayPasswordVisible.value;
  final _resetPayPasswordVisible = false.obs;

  /// 设置是否显示密码
  set resetPayPasswordVisible(bool value) => _resetPayPasswordVisible(value);

  /// 是否显示确认密码
  bool get resetPayPassword2Visible => _resetPayPassword2Visible.value;
  final _resetPayPassword2Visible = false.obs;

  /// 设置是否显示确认密码
  set resetPayPassword2Visible(bool value) => _resetPayPassword2Visible(value);

  /// 最大倒计时
  final _maxCountDownDuration = const Duration(seconds: 60);

  /// 是否倒计时
  bool get isCountDown => _isCountDown.value;
  final _isCountDown = false.obs;

  /// 设置是否倒计时
  set isCountDown(bool value) => _isCountDown(value);

  /// 倒计时
  Duration get countDownDuration => _countDownDuration.value;
  final _countDownDuration = Duration.zero.obs;

  /// 设置倒计时
  set countDownDuration(Duration value) => _countDownDuration(value);

  /// 倒计时开始
  void startCountDown() {
    _resetPayPasswordIsSendPhoneCode(true);
    _countDownTime = DateTime.now();
    _countDownDuration(_maxCountDownDuration);
    _isCountDown(true);
  }

  /// 倒计时结束
  void finishCountDown() {
    _isCountDown(false);
    _countDownDuration(Duration.zero);
  }

  /// 获取重置密码验证码
  Future<void> getResetPayPasswordPhoneCode() async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '获取中');
    try {
      final _result = await getResetPayPasswordPhoneCodeService(
        phone: userController.userInfo.phone!,
      );
      // 有效判断
      if (_result.success) {
        // 获取手机验证码成功，开始倒计时
        startCountDown();
      }
      await _toastCancel();
      DSToast.show(text: _result.message ?? '获取验证码失败');
      return;
    } catch (error, stackTrace) {
      Logger().debug(
        'getResetPayPasswordPhoneCode',
        error: error,
        stackTrace: stackTrace,
      );
    }
    await _toastCancel();
    DSToast.show(text: '获取验证码失败');
  }

  /// 填写支付密码是否正确
  bool checkResetPayPassword(String password) {
    if (password.isEmpty) {
      DSToast.show(text: '密码不能为空');
      return false;
    }
    if (password.length != 6) {
      DSToast.show(text: '密码为6位');
      return false;
    }
    return true;
  }

  /// 提交重置密码
  Future<void> commitResetPayPassword() async {
    if (!checkResetPayPassword(resetPayPassword)) {
      return;
    }
    if (!checkResetPayPassword(resetPayPassword2)) {
      return;
    }
    if (resetPayPassword != resetPayPassword2) {
      DSToast.show(text: '两次密码不一致');
      return;
    }
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '重置中');
    try {
      final _result = await resetPayPasswordService(
        captcha: resetPayPasswordPhoneCode,
        pin: resetPayPassword,
      );
      // 有效判断
      if (!_result.success) {
        await _toastCancel();
        DSToast.show(text: _result.message ?? '重置失败');
        return;
      }
      if (!signController.isSignIn) {
        DSToast.show(text: _result.message ?? '重置成功');
        Get.back<void>();
      } else {
        DSToast.show(text: '重置成功', multiline: true);
        Get.until((route) => Get.currentRoute == SettingPageKeys.setting);
      }
      return;
    } catch (error, stackTrace) {
      Logger().debug(
        'commitResetPayPassword',
        error: error,
        stackTrace: stackTrace,
      );
    }
    await _toastCancel();
    DSToast.show(text: '重置失败');
  }
}
