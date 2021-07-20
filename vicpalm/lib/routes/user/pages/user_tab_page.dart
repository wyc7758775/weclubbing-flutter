import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'user_wrap.dart';

/// 主页用户标签页
class UserHomeTabPage extends GetView<UserController> {
  /// 登录控制器
  // final _signController = Get.find<SignController>();

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      body: mainView(context),
    );
  }

  Future<bool> _onRefresh() async {
    print('下拉刷新！');
    await Future.delayed(const Duration(seconds: 2), () {
      return true;
    });
    return true;
  }

  /// 页面架构
  Widget mainView(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: UserWrap(),
          // RefreshIndicator(
          //   onRefresh: _onRefresh,
          //   child: UserWrap(),
          // ),
        )
      ],
    );
  }
}
