import 'package:flutter/material.dart';
import 'package:military_training/routes/user/controllers/user_controller.dart';
import 'package:military_training/routes/user/pages/login.dart';

/// 路由扩展
extension NavigatorEx on Navigator {
  /// 跳转路由
  Future<T?> pushRoute<T>(BuildContext context, Widget widget) {
    return Navigator.of(context)
        .push(MaterialPageRoute<T>(builder: (_) => widget));
  }

  /// 跳转路由判断登陆
  static Future<T?> pushRouteCheck<T>(
      BuildContext context, Widget widget) async {
    if (!UserController.instance.isLogin) {
      await _toLogin(context);
      if (!UserController.instance.isLogin) {
        Navigator.pop(context);
      }
    }

    return Navigator.of(context)
        .push(MaterialPageRoute<T>(builder: (_) => widget));
  }

  /// 跳转登陆
  static Future<void> _toLogin(BuildContext context) {
    return Navigator.of(context)
        .push(MaterialPageRoute<dynamic>(builder: (_) => const Login()));
  }
}
