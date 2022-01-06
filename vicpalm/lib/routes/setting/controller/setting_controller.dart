import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/utils/mixin.dart';
import 'package:com_weclubbing_vicpalm/routes/user/commons/user_info_util.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 倒计时开始时间
DateTime? _countDownTime;

/// 控制器
class SettingController extends GetxController
    with SettingService, SignMixinUtil {
  /// 构造
  SettingController();

  /// 登录控制器
  final signController = Get.find<SignController>();

  /// 用户控制器
  final userController = Get.find<UserController>();

  @override
  void onInit() {
    super.onInit();
    editUserNicknameTextController =
        TextEditingController(text: userController.userInfo.nickname);
    editUserIntroTextController =
        TextEditingController(text: userController.userInfo.intro);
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
    editUserNicknameTextController.dispose();
    editUserIntroTextController.dispose();
  }

  /// 编辑用户昵称控制器
  late TextEditingController editUserNicknameTextController;

  /// 编辑用户简介控制器
  late TextEditingController editUserIntroTextController;

  /// 重置用户昵称控制器
  void resetEditTextControllerValue() {
    editUserNicknameTextController.text =
        userController.userInfo.nickname ?? '';
    editUserIntroTextController.text = userController.userInfo.intro ?? '';
  }

  /// 修改用户信息
  Future<bool> changeUserProfile({
    String? headimg,
    String? nickname,
    String? sex,
    String? birthday,
    String? intro,
    bool validNickname = false,
    bool validIntro = false,
  }) async {
    final _userInfo = userController.userInfo;
    final _headimg = headimg ?? _userInfo.headimg;
    final _nickname = nickname ?? editUserNicknameTextController.text.trim();
    final _sex = sex ?? _userInfo.sex;
    final _birthday = birthday ?? _userInfo.birthdayString;
    final _intro = intro ?? editUserIntroTextController.text.trim();

    if (validNickname) {
      if (_nickname.isEmpty) {
        DSToast.show(text: '昵称不能为空');
        return false;
      }
      if (_nickname.length < 2 || _nickname.length > 12) {
        DSToast.show(text: '昵称为2-12位字符');
        return false;
      }
    }
    if (validIntro) {
      if (_intro.isEmpty) {
        DSToast.show(text: '简介不能为空');
        return false;
      }
      if (_intro.length < 2 || _intro.length > 50) {
        DSToast.show(text: '简介为2-50位字符');
        return false;
      }
    }

    final _cancelToast = DSToast.show(type: DSToastType.loading);
    final _results = await Future.wait(
      [
        changeUserProfileService(
          headimg: _headimg,
          nickname: _nickname,
          sex: _sex,
          birthday: _birthday,
        ),
        changeUserIntroService(intro: _intro),
      ],
    );
    if (_results[0] != null && _results[1] != null) {
      await userController.getUserInfo();
      await _cancelToast();
      resetEditTextControllerValue();
      DSToast.show(text: '修改成功');
      return true;
    }
    await _cancelToast();
    DSToast.show(
      text:
          _results.firstWhereOrNull((e) => e == null || !e.success)?.message ??
              '修改失败',
    );
    return false;
  }

  /// 是否发送验证码
  bool get deletePhoneIsSendPhoneCode => _deletePhoneIsSendPhoneCode.value;
  final _deletePhoneIsSendPhoneCode = false.obs;

  /// 设置是否发送验证码
  set deletePhoneIsSendPhoneCode(bool value) =>
      _deletePhoneIsSendPhoneCode(value);

  /// 验证码
  String get deletePhoneCode => _deletePhoneCode.value;
  final _deletePhoneCode = ''.obs;

  /// 设置验证码
  set deletePhoneCode(String value) => _deletePhoneCode(value);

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
    _deletePhoneIsSendPhoneCode(true);
    _countDownTime = DateTime.now();
    _countDownDuration(_maxCountDownDuration);
    _isCountDown(true);
  }

  /// 倒计时结束
  void finishCountDown() {
    _isCountDown(false);
    _countDownDuration(Duration.zero);
  }

  /// 注销手机验证码
  Future<void> getDeleteAccountPhoneCode() async {
    final _cancelToast = DSToast.show(type: DSToastType.loading, text: '获取中');
    final _result = await getDeleteAccountPhoneCodeService(
      phone: userController.userInfo.phone ?? '',
    );
    // 有效判断
    if (_result.success) {
      // 获取手机验证码成功，开始倒计时
      startCountDown();
    }
    await _cancelToast();
    DSToast.show(text: _result.message ?? '获取验证码失败');
  }

  /// 注销手机
  Future<void> commitDeleteAccount() async {
    if (!checkPhoneCode(deletePhoneCode)) {
      return;
    }
    final _cancelToast = DSToast.show(type: DSToastType.loading, text: '注销中');
    final _result = await deleteAccountService(
      captcha: deletePhoneCode,
    );
    await _cancelToast();
    // 有效判断
    if (_result == null || !_result.success) {
      DSToast.show(text: _result?.message ?? '注销失败');
      return;
    }
    await signController.signOut();
  }
}
