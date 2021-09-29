import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/services/sign_bind_phone_service.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/utils/mixin.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

/// 倒计时开始时间
DateTime? _countDownTime;

/// 控制器
class SignBindPhoneController extends GetxController
    with SignBindPhoneService, SignMixinUtil {
  /// 构造
  SignBindPhoneController();

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 手机号
  String get signBindPhone => _signBindPhone.value;
  final _signBindPhone = ''.obs;

  /// 设置手机号
  set signBindPhone(String value) => _signBindPhone(value);

  /// 是否发送验证码
  bool get signBindPhoneIsSendPhoneCode => _signBindPhoneIsSendPhoneCode.value;
  final _signBindPhoneIsSendPhoneCode = false.obs;

  /// 设置是否发送验证码
  set signBindPhoneIsSendPhoneCode(bool value) =>
      _signBindPhoneIsSendPhoneCode(value);

  /// 验证码
  String get signBindPhoneCode => _signBindPhoneCode.value;
  final _signBindPhoneCode = ''.obs;

  /// 设置验证码
  set signBindPhoneCode(String value) => _signBindPhoneCode(value);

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

  /// 获取绑定手机验证码
  Future<void> getSignInWechatBindPhoneCode() async {
    if (!_signController.checkAgreement()) {
      return;
    }
    if (!checkPhone(signBindPhone)) {
      return;
    }
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '获取中');
    try {
      final _result =
          await getSignInWechatBindPhoneCodeService(phone: signBindPhone);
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
        'getSignInWechatBindPhoneCode',
        error: error,
        stackTrace: stackTrace,
      );
    }
    await _toastCancel();
    DSToast.show(text: '获取验证码失败');
  }

  /// 倒计时开始
  void startCountDown() {
    _signBindPhoneIsSendPhoneCode(true);
    _countDownTime = DateTime.now();
    _countDownDuration(_maxCountDownDuration);
    _isCountDown(true);
  }

  /// 倒计时结束
  void finishCountDown() {
    _isCountDown(false);
    _countDownDuration(Duration.zero);
  }

  /// 验证绑定手机验证码
  Future<void> validSignInWechatPhoneCode() async {
    if (!checkPassword(signBindPhone)) {
      return;
    }
    if (!checkPhoneCode(signBindPhoneCode)) {
      return;
    }
    final _toastCancel = DSToast.show(type: DSToastType.loading);
    try {
      final _result = await validSignInWechatPhoneCaptchaService(
        phone: signBindPhone,
        captcha: signBindPhoneCode,
      );
      // 有效判断
      if (!_result.success) {
        await _toastCancel();
        DSToast.show(text: _result.result?.message ?? '校验失败');
        return;
      }
      await _toastCancel();
      await _signController.commitSignInWechat(phone: signBindPhone);
      return;
    } catch (error, stackTrace) {
      Logger().debug(
        'validSignInWechatPhoneCode',
        error: error,
        stackTrace: stackTrace,
      );
    }
    await _toastCancel();
    DSToast.show(text: '校验失败');
  }
}
