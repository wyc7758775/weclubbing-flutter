import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/services/sign_up_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/utils/mixin.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

/// 倒计时开始时间
DateTime? _countDownTime;

/// 控制器
class SignUpPhoneController extends GetxController
    with SignUpService, SignMixinUtil {
  /// 构造
  SignUpPhoneController();

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 手机号
  String get signUpPhone => _signUpPhone.value;
  final _signUpPhone = ''.obs;

  /// 设置手机号
  set signUpPhone(String value) => _signUpPhone(value);

  /// 是否发送验证码
  bool get signUpIsSendPhoneCode => _signUpIsSendPhoneCode.value;
  final _signUpIsSendPhoneCode = false.obs;

  /// 设置是否发送验证码
  set signUpIsSendPhoneCode(bool value) => _signUpIsSendPhoneCode(value);

  /// 验证码
  String get signUpPhoneCode => _signUpPhoneCode.value;
  final _signUpPhoneCode = ''.obs;

  /// 设置验证码
  set signUpPhoneCode(String value) => _signUpPhoneCode(value);

  /// 密码
  String get signUpPassword => _signUpPassword.value;
  final _signUpPassword = ''.obs;

  /// 设置密码
  set signUpPassword(String value) => _signUpPassword(value);

  /// 确认密码
  String get signUpPassword2 => _signUpPassword2.value;
  final _signUpPassword2 = ''.obs;

  /// 设置确认密码
  set signUpPassword2(String value) => _signUpPassword2(value);

  /// 密码
  bool get signUpPasswordVisible => _signUpPasswordVisible.value;
  final _signUpPasswordVisible = false.obs;

  /// 设置密码
  set signUpPasswordVisible(bool value) => _signUpPasswordVisible(value);

  /// 确认密码
  bool get signUpPassword2Visible => _signUpPassword2Visible.value;
  final _signUpPassword2Visible = false.obs;

  /// 设置确认密码
  set signUpPassword2Visible(bool value) => _signUpPassword2Visible(value);

  /// 注册步骤
  int get signUpStep => _signUpStep.value;
  final _signUpStep = 1.obs;

  /// 设置注册步骤
  set signUpStep(int value) => _signUpStep(value);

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

  /// 获取手机注册验证码
  Future<void> getSignUpPhoneCode() async {
    if (!_signController.checkAgreement()) {
      return;
    }
    if (!checkPhone(signUpPhone)) {
      return;
    }
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '获取中');
    try {
      final _result = await getSignUpPhoneCodeService(phone: signUpPhone);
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
        'getSignUpPhoneCode',
        error: error,
        stackTrace: stackTrace,
      );
    }
    await _toastCancel();
    DSToast.show(text: '获取验证码失败');
  }

  /// 倒计时开始
  void startCountDown() {
    _signUpIsSendPhoneCode(true);
    _countDownTime = DateTime.now();
    _countDownDuration(_maxCountDownDuration);
    _isCountDown(true);
  }

  /// 倒计时结束
  void finishCountDown() {
    _isCountDown(false);
    _countDownDuration(Duration.zero);
  }

  /// 手机注册步骤
  Future<void> signUpPhoneStep() async {
    if (signUpStep == 1) {
      await _validRegisterCaptcha();
    } else {
      await _signUpPhonePassword();
    }
  }

  /// 校验手机注册验证码
  Future<void> _validRegisterCaptcha() async {
    // 检查手机是否正确
    if (!checkPhone(signUpPhone)) {
      return;
    }
    // 验证码校验
    if (!checkPhoneCode(signUpPhoneCode)) {
      return;
    }
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '校验中');
    try {
      final _result = await signUpPhoneValidCaptchaService(
        phone: signUpPhone,
        captcha: signUpPhoneCode,
      );
      // 有效判断
      if (_result.isValid && _result.result!.data!) {
        // 校验手机验证码成功，跳到第二步
        _signUpStep(2);
      }
      await _toastCancel();
      DSToast.show(text: _result.result?.message ?? '验证码错误');
      return;
    } catch (error, stackTrace) {
      Logger().debug(
        'validRegisterCaptcha',
        error: error,
        stackTrace: stackTrace,
      );
    }
    await _toastCancel();
    DSToast.show(text: '校验验证码失败');
  }

  /// 提交注册
  Future<void> _signUpPhonePassword() async {
    if (!checkPassword(signUpPassword)) {
      return;
    }
    if (!checkPassword(signUpPassword2)) {
      return;
    }
    if (signUpPassword != signUpPassword2) {
      DSToast.show(text: '两次密码不一致');
      return;
    }
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '注册中');
    try {
      final _result = await signUpPhonePasswordService(
        phone: signUpPhone,
        password: signUpPassword,
      );
      // 有效判断
      if (!_result.isValid) {
        await _toastCancel();
        DSToast.show(text: _result.result?.message ?? '注册失败');
        return;
      }
      _signController.signInPhone = signUpPhone;
      _signController.signInPassword = signUpPassword;
      final _isSignIn = await _signController.signInPhonePassword();
      if (!_isSignIn) {
        Get.back<void>();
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
    DSToast.show(text: '注册失败');
  }
}
