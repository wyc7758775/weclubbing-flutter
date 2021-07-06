import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_request_model.dart';

/// 登录界面
@GetXRouteGetPage(name: SignPageKeys.signIn, binding: SignBinding)
class SignInPage extends GetView<SignController> {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 登录
  void signIn() {
    if (!_signController.isSignIn) {
      _signController.signInWithUsernameAndPassword(
        SignInRequestModel(
          username: '18074927355',
          password: 'lifehale1993',
        ),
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
            DSButton(
                onPress: signIn,
                child: Obx(
                  () => Text(
                    // 'sign_in'.tr,
                    (_signController.isSignIn &&
                            _userController.userInfo.value.id != null
                        ? _userController.userInfo.value.nickname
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
