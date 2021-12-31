import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/services/sign_reset_password_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/utils/mixin.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 倒计时开始时间
DateTime? _countDownTime;

/// 控制器
class SignResetPasswordController extends GetxController
    with SignResetPasswordService, SignMixinUtil {
  /// 构造
  SignResetPasswordController();

  /// 登录控制器
  final signController = Get.find<SignController>();

  /// 手机号输入控制器
  final signResetPasswordPhoneController = TextEditingController();

  /// 手机号
  String get signResetPasswordPhone => _signResetPasswordPhone.value;
  final _signResetPasswordPhone = ''.obs;

  /// 设置手机号
  set signResetPasswordPhone(String value) => _signResetPasswordPhone(value);

  /// 是否发送验证码
  bool get signResetPasswordIsSendPhoneCode =>
      _signResetPasswordIsSendPhoneCode.value;
  final _signResetPasswordIsSendPhoneCode = false.obs;

  /// 设置是否发送验证码
  set signResetPasswordIsSendPhoneCode(bool value) =>
      _signResetPasswordIsSendPhoneCode(value);

  /// 验证码
  String get signResetPasswordPhoneCode => _signResetPasswordPhoneCode.value;
  final _signResetPasswordPhoneCode = ''.obs;

  /// 设置验证码
  set signResetPasswordPhoneCode(String value) =>
      _signResetPasswordPhoneCode(value);

  /// 密码
  String get signResetPassword => _signResetPassword.value;
  final _signResetPassword = ''.obs;

  /// 设置密码
  set signResetPassword(String value) => _signResetPassword(value);

  /// 确认密码
  String get signResetPassword2 => _signResetPassword2.value;
  final _signResetPassword2 = ''.obs;

  /// 设置确认密码
  set signResetPassword2(String value) => _signResetPassword2(value);

  /// 是否显示密码
  bool get signResetPasswordVisible => _signResetPasswordVisible.value;
  final _signResetPasswordVisible = false.obs;

  /// 设置是否显示密码
  set signResetPasswordVisible(bool value) => _signResetPasswordVisible(value);

  /// 是否显示确认密码
  bool get signResetPassword2Visible => _signResetPassword2Visible.value;
  final _signResetPassword2Visible = false.obs;

  /// 设置是否显示确认密码
  set signResetPassword2Visible(bool value) =>
      _signResetPassword2Visible(value);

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

  /// 初始化
  Future<void> init() async {
    if (signController.isSignIn) {
      signResetPasswordPhone = signController.signInData.phone ?? '';
      signResetPasswordPhoneController.text = signResetPasswordPhone;
    }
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

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 获取重置密码验证码
  Future<void> getSignResetPasswordPhoneCode() async {
    if (!signController.checkAgreement()) {
      return;
    }
    if (!checkPhone(signResetPasswordPhone)) {
      return;
    }
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '获取中');
    try {
      final _result = await getSignResetPasswordPhoneCodeService(
          phone: signResetPasswordPhone);
      // 有效判断
      if (_result.isValid && _result.result!.data!) {
        // 获取手机验证码成功，开始倒计时
        startCountDown();
      }
      await _toastCancel();
      DSToast.show(text: _result.result?.message ?? '获取验证码失败');
      return;
    } catch (error, stackTrace) {
      Logger().debug(
        'getSignResetPasswordPhoneCode',
        error: error,
        stackTrace: stackTrace,
      );
    }
    await _toastCancel();
    DSToast.show(text: '获取验证码失败');
  }

  /// 倒计时开始
  void startCountDown() {
    _signResetPasswordIsSendPhoneCode(true);
    _countDownTime = DateTime.now();
    _countDownDuration(_maxCountDownDuration);
    _isCountDown(true);
  }

  /// 倒计时结束
  void finishCountDown() {
    _isCountDown(false);
    _countDownDuration(Duration.zero);
  }

  /// 提交重置密码
  Future<void> commitSignResetPassword() async {
    if (!checkPassword(signResetPassword)) {
      return;
    }
    if (!checkPassword(signResetPassword2)) {
      return;
    }
    if (signResetPassword != signResetPassword2) {
      DSToast.show(text: '两次密码不一致');
      return;
    }
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '重置中');
    try {
      final _result = await signResetPasswordService(
        phone: signResetPasswordPhone,
        captcha: signResetPasswordPhoneCode,
        password: signResetPassword,
      );
      // 有效判断
      if (!_result.isValid) {
        await _toastCancel();
        DSToast.show(text: _result.result?.message ?? '重置失败');
        return;
      }
      if (!signController.isSignIn) {
        DSToast.show(text: _result.result?.message ?? '重置成功');
        Get.back<void>();
      } else {
        await signController.signOut();
        DSToast.show(text: '重置成功，请重新登录', multiline: true);
        signController.backToHomeRoute();
      }
      return;
    } catch (error, stackTrace) {
      Logger().debug(
        'validRegisterCaptcha',
        error: error,
        stackTrace: stackTrace,
      );
    }
    await _toastCancel();
    DSToast.show(text: '重置失败');
  }
}
