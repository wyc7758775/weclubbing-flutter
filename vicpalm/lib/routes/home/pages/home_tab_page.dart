import 'package:flutter/material.dart';

import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_request_model.dart';

import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/setting/pages/setting_page.dart';

/// 主页标签页
class HomeTabPage extends GetView<UserController> {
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
            DSButton(
              onPress: _sign,
              children: [
                Obx(
                  () => Text(
                    _signController.isSignIn &&
                            controller.userInfo.value.id != null
                        ? '${controller.userInfo.value.nickname ?? '未知'}, 退出登录'
                        : '登录',
                  ),
                ),
                FlatButton(
                  textColor: Colors.blue,
                  onPressed: () {
                    //导航到新路由
                    Navigator.push<dynamic>(context, MaterialPageRoute<dynamic>(builder: (BuildContext context) => SettingPage()));
                    // Navigator.push<dynamic>( context,
                    //     MaterialPageRoute<dynamic>(builder: (context) {
                    //       return SettingPage();
                    //     }));
                  },
                  child: const Text("open new route"),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _sign() {
    DebounceHelper.debounce('text_sign', () {
      if (!_signController.isSignIn) {
        _signController.signInWithUsernameAndPassword(
          SignInRequestModel(
            username: '18074927355',
            password: 'lifehale1993',
          ),
        );
      } else {
        _signController.signOut();
      }
    });
  }
}
