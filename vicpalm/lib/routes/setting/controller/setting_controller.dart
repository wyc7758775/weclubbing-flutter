import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/commons/user_info_util.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class SettingController extends GetxController with SettingService {
  /// 构造
  SettingController();

  /// 用户控制器
  final userController = Get.find<UserController>();

  @override
  void onInit() {
    super.onInit();
    editUserNicknameTextController =
        TextEditingController(text: userController.userInfo.nickname);
    editUserIntroTextController =
        TextEditingController(text: userController.userInfo.intro);
  }

  @override
  void onClose() {
    super.onClose();
    editUserNicknameTextController.dispose();
    editUserIntroTextController.dispose();
  }

  /// 编辑用户昵称控制器
  late TextEditingController editUserNicknameTextController;

  /// 修改用户信息
  Future<void> changeUserNickname() async {
    final _oldText = userController.userInfo.nickname;
    final _text = editUserNicknameTextController.text.trim();
    if (_oldText == _text) {
      Get.back<void>();
      return;
    }
    if (_text.isEmpty) {
      DSToast.show(text: '昵称不能为空');
      return;
    }
    if (_text.length < 2 || _text.length > 12) {
      DSToast.show(text: '昵称为2-12位字符');
      return;
    }
    final _result = await changeUserProfile(nickname: _text);
    if (_result != null) {
      Get.back<void>();
      return;
    }
  }

  /// 编辑用户简介控制器
  late TextEditingController editUserIntroTextController;

  /// 修改用户简介
  Future<void> changeUserIntro() async {
    final _oldText = userController.userInfo.intro;
    final _text = editUserIntroTextController.text.trim();
    if (_oldText == _text) {
      Get.back<void>();
      return;
    }
    if (_text.isEmpty) {
      DSToast.show(text: '简介不能为空');
      return;
    }
    if (_text.length < 2 || _text.length > 50) {
      DSToast.show(text: '简介为2-50位字符');
      return;
    }
    final _result = await changeUserIntroService(intro: _text);
    if (_result != null) {
      Get.back<void>();
      userController.getUserInfo();
      DSToast.show(text: '修改成功');
      return;
    }
    DSToast.show(text: _result?.message ?? '修改失败');
  }

  /// 修改用户信息
  Future<ApiClientResult<void>?> changeUserProfile({
    String? headimg,
    String? nickname,
    String? birthday,
    String? sex,
  }) async {
    final _cancelToast = DSToast.show(type: DSToastType.loading);
    final _userInfo = userController.userInfo;
    final _headimg = headimg ?? _userInfo.headimg;
    final _nickname = nickname ?? _userInfo.nickname;
    final _birthday = birthday ?? _userInfo.birthdayString;
    final _sex = sex ?? _userInfo.sex;
    final _result = await changeUserProfileService(
      headimg: _headimg,
      nickname: _nickname,
      birthday: _birthday,
      sex: _sex,
    );
    if (_result != null) {
      await userController.getUserInfo();
      await _cancelToast();
      DSToast.show(text: '修改成功');
      return _result;
    }
    await _cancelToast();
    DSToast.show(text: _result?.message ?? '修改失败');
    return null;
  }
}
