import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/im_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

///手机登录页面
@GetXRouteGetPage(name: SignPageKeys.signInPhone, binding: SignBinding)
class SignInPhonePage extends GetView<SignController> {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 用户控制器
  final _imController = Get.find<IMController>();

  // String _phone = '18933333333';
  // String _password = '123456';
  String _phone = '13687877147';
  String _password = '123456';

  /// 登录
  void signIn() {
    if (!_signController.isSignIn) {
      _signController.signInWithUsernameAndPassword(
        _phone,
        _password,
      );
    } else {
      Get.toNamed<dynamic>(UserPageKeys.user);
    }
  }

  /// 注销
  void signOut() {
    if (_signController.isSignIn) {
      _signController.signOut();
      _imController.signOutEaseMod();
    }
  }

  /// 返回
  void back() {
    Get.back<dynamic>();
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(16),
              child: DSFieldTheme(
                data: DSFieldThemeData(),
                child: DSField(
                  value: _phone,
                  hint: '请输入手机号码',
                  maxLength: 11,
                  change: (v) => _phone = v,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: DSFieldTheme(
                data: DSFieldThemeData(),
                child: DSField(
                  //type: DSFieldType.passwordRect,
                  value: _password,
                  hint: '请输入账号密码',
                  maxLength: 11,
                  change: (v) => _password = v,
                ),
              ),
            ),
            DSButton(
              onPress: signIn,
              size: DSButtonSize.large,
              mainAxisSize: MainAxisSize.max,
              type: DSButtonType.primary,
              child: Obx(
                () => Text(
                  // 'sign_in'.tr,
                  (_signController.isSignIn &&
                          _userController.userInfo.id != null
                      ? _userController.userInfo.nickname
                      : 'sign_in'.tr)!,
                ),
              ),
            ),
            DSButton(
              onPress: signOut,
              child: Text('sign_out'.tr),
            ),
            DSButton(
              onPress: back,
              child: Text('back'.tr),
            ),
          ],
        ),
      ),
    );
  }
}
