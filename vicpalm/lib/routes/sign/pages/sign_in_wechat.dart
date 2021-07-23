import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
///import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';

///微信登录页面
@GetXRouteGetPage(name: SignPageKeys.signInWechat, binding: SignBinding)
class SignInWechatPage extends GetView<SignController> {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 用户控制器
  ///final _userController = Get.find<UserController>();

  /// 登录
  void signIn() {
    //测试直接调用，后续再判断
    _signController.signWechat();

    // if (!_signController.isSignIn) {
    //   _signController.signWechat();
    // } else {
    //   Get.toNamed<dynamic>(UserPageKeys.user);
    // }
  }

  /// 注销
  void signOut() {
    if (_signController.isSignIn) {
      _signController.signOut();
    }
  }

  /// 返回
  void back() {
    Get.back<dynamic>();
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(

      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Row(
              children: <Widget>[
              Expanded(
                child:Padding(
                    padding:const EdgeInsets.only(left: 16, right: 16),
                    child:DSButton(
                    onPress: signIn,
                    size: DSButtonSize.large,
                    mainAxisSize:MainAxisSize.max,
                    type: DSButtonType.primary,
                    child: Text('sign_in_wechat'.tr)
                  )
                 )
                )
              ]
            ),
            Padding(
              padding:const EdgeInsets.all(16),
              child:Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('注册即代表同意'.tr),
                  DSText(
                      style:TextStyle(color: DSColors.blue),
                      data:"”用户协议“".tr)
                ],
              ) ,
            )

          ],
        ),
      ),
    );
  }
}
