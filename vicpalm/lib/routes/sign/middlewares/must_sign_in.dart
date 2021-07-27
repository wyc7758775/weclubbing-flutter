import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';

/// 登录检查中间件
/// 未登录跳转到登录页
class MustSignIn extends GetMiddleware {
  ///
  MustSignIn() : super(priority: -1);

  @override
  RouteSettings? redirect(String? route) {
    /// 登录控制器
    final _signController = Get.find<SignController>();
    if (_signController.isSignIn) {
      return null;
    }
    return const RouteSettings(name: SignPageKeys.signIn);
  }
}

// {...pageKeys, ...pageKey}
