import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:flutter/material.dart';

/// 登录检查中间件
/// 未登录跳转到登录页
class MustSignIn extends GetMiddleware {
  ///
  MustSignIn() : super(priority: -1);

  @override
  RouteSettings? redirect(String? route) {
    const _signRoute = RouteSettings(name: SignPageKeys.signIn);

    final _isRegistered = Get.isRegistered<SignController>();
    if (!_isRegistered) {
      return _signRoute;
    }

    final _signController = Get.find<SignController>();
    if (!_signController.isSignIn) {
      return _signRoute;
    }
  }
}
