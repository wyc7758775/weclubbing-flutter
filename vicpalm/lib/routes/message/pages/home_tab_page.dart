import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 主页消息标签页
class MessageHomeTabPage extends GetView<UserController> {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Obx(
              () => Text(
                // 'sign_in'.tr,
                _signController.isSignIn && controller.userInfo.value.id != null
                    ? controller.userInfo.value.nickname!
                    : '...',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
