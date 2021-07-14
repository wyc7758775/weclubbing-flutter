import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/shopping_cart/pages/shopping_cart.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import '../widgets/profile-image.dart';

/// 主页用户标签页
class UserHomeTabPage extends GetView<UserController> {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MainView(context),
    );
  }

  Future<bool> _onRefresh() async {
    await Future.delayed(const Duration(seconds: 2), () {
      return true;
    });
    return true;
  }

  Widget MainView(BuildContext context) {
    return Column(
      children: [
        Expanded(
            child: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: Container(
                height: 160,
                decoration: BoxDecoration(
                  color: DSColors.primaryColor,
                  borderRadius:
                      const BorderRadius.vertical(bottom: Radius.circular(16)),
                ),
              ),
            ),
            RefreshIndicator(
              onRefresh: _onRefresh,
              child: SingleChildScrollView(
                child: Column(
                  children: [userInfo(context), myStore(context)],
                ),
              ),
            ),
          ],
        ))
      ],
    );
  }

  /// 用户/企业信息
  Widget userInfo(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 60),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          ProfileImage(
              'https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg'),
          Container(
            margin: const EdgeInsets.only(left: 16),
            child: Text(
              _signController.isSignIn && controller.userInfo.id != null
                  ? controller.userInfo.nickname!
                  : '点头像进入购物车页面',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  /// 我的店铺
  Widget myStore(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 24),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  /// 我的收益

  /// 我的订单

  /// 我的推广

  /// 分店管理

  /// 企业切换

  /// 客户数据 By 企业角色

  /// 人员管理 By 企业角色

  /// 帮助中心

  /// 资询广场

  /// 解决方案
}
