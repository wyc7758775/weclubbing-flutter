import 'package:flutter/material.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/address/pages/city_choose.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/im/controllers/im_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 主页聊天标签页
class IMHomeTabPage extends StatefulWidget {
  ///
  const IMHomeTabPage({Key? key}) : super(key: key);

  @override
  _IMHomeTabPageState createState() => _IMHomeTabPageState();
}

class _IMHomeTabPageState extends State<IMHomeTabPage>
    with AutomaticKeepAliveClientMixin {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 聊天控制器
  final _controller = Get.find<IMController>();

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Obx(
              () => Text(
                // 'sign_in'.tr,
                _signController.isSignIn && _userController.userInfo.id != null
                    ? _userController.userInfo.nickname!
                    : '...',
              ),
            ),
            DSTouchable(
                onPress: () {
                  Get.to<CityChoosePage>(CityChoosePage());
                },
                child: const DSText(
                  data: '点我进购物车',
                )),
          ],
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
