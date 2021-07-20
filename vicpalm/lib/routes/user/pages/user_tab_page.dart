import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/user_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'user_wrap.dart';

/// 主页用户标签页
@GetXRouteGetPage(name: UserPageKeys.user, binding: UserBinding)
class UserHomeTabPage extends GetView<UserController> {
  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      body: mainView(context),
    );
  }

  /// 页面架构
  Widget mainView(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: UserWrap(),
        )
      ],
    );
  }
}
