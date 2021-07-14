import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import '../widgets/profile-image.dart';
import '../widgets/grid-title.dart';

/// 主页用户标签页
class UserHomeTabPage extends GetView<UserController> {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      body: mainView(context),
    );
  }

  Future<bool> _onRefresh() async {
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
          child: RefreshIndicator(
            onRefresh: _onRefresh,
            child: SingleChildScrollView(
                child: Stack(
              children: [
                Container(
                    // margin: const EdgeInsets.only(top: 60),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    height: 190,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fn.sinaimg.cn%2Fsinacn10104%2F209%2Fw1080h729%2F20190818%2F5ffc-ichcymw6092344.jpg&refer=http%3A%2F%2Fn.sinaimg.cn&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1628751484&t=92690adf7b36e1be653d20e405bc74aa',
                        ),
                        fit: BoxFit.cover,
                      ),
                    )),
                Column(
                  children: [
                    userInfo(context),
                    myStore(context),
                    myIncome(context),
                    myIncome(context),
                    myIncome(context),
                    myIncome(context)
                  ],
                ),
              ],
            )),
          ),
        )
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
            const ProfileImage(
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
        ));
  }

  /// 我的店铺
  Widget myStore(BuildContext context) {
    return GridHasTitle();
  }

  /// 我的收益
  Widget myIncome(BuildContext context) {
    return GridHasTitle();
  }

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
