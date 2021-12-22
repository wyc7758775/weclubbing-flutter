import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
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
}
