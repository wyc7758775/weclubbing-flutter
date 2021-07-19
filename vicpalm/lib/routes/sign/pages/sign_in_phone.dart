import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

///手机登录页面
@GetXRouteGetPage(name: SignPageKeys.signInPhone, binding: SignBinding)
class SignInPhonePage extends GetView<SignController> {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 登录
  void signIn() {
    if (!_signController.isSignIn) {
      _signController.signInWithUsernameAndPassword(
        '18933333333',
        '123456',
      );
    } else {
      Get.toNamed<dynamic>(UserPageKeys.user);
    }
  }

  /// 注销
  void signOut() {
    if (_signController.isSignIn) {
      _signController.signOut();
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
              padding:const EdgeInsets.all(16),
              child:DSFieldTheme(data: DSFieldThemeData(

              ),
                  child: DSField(
                    hint: '请输入手机号码',
                    maxLength: 11,

                  )),
            ),
            Padding(
              padding:const EdgeInsets.all(16),
              child:DSFieldTheme(data: DSFieldThemeData(

              ),
                  child: DSField(
                    //type: DSFieldType.passwordRect,
                    hint: '请输入账号密码',
                    maxLength: 11,

                  ))
            ),
            DSButton(
                onPress: signIn,
                size: DSButtonSize.large,
                mainAxisSize:MainAxisSize.max,
                type: DSButtonType.primary,
                child: Obx(
                      () => Text(
                    // 'sign_in'.tr,
                    (_signController.isSignIn &&
                        _userController.userInfo.id != null
                        ? _userController.userInfo.nickname
                        : 'sign_in'.tr)!,
                  ),
                )),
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
