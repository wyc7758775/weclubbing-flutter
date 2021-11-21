import 'package:military_training/commons/get_x/get_x.dart';
import 'package:military_training/routes/sign/bindings/sign_binding.dart';
import 'package:military_training/routes/sign/constants/page_keys.dart';
import 'package:military_training/routes/sign/controllers/sign_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:military_training/routes/sign/bindings/sign_binding.dart';
export 'package:military_training/routes/sign/constants/page_keys.dart';

/// 登录界面
@GetXRouteGetPage(name: SignPageKeys.signIn, binding: SignBinding)
class SignInPage extends GetView<SignController> {
  /// 构造
  const SignInPage({Key? key}) : super(key: key);

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}
