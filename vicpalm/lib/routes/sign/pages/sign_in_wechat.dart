import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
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
    if (!_signController.isSignIn) {
      _signController.signWechat();
    } else {
      Get.toNamed<dynamic>(UserPageKeys.user);
    }
  }

  /// 注销
  void signOut() {
    if (_signController.isSignIn) {
      _signController.signOut();
    }
  }

  /// 跳转手机登录页
  void signInPhonePage() {
    Get.toNamed<dynamic>(SignPageKeys.signInPhone);
  }

  /// 跳转到协议
  void jumpAgreementPage() {
    DSToast.show(text: '还没有协议页面哦');
    ///Get.toNamed<dynamic>(SignPageKeys.signIn);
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
      body: Stack(
        alignment: Alignment.center,
        children: [
          Center(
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
                  child:DSTouchable(
                    onPress: jumpAgreementPage,
                      child:Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          DSText(data:'sign_agree'.tr),
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: DSText(
                                style:TextStyle(color: DSColors.blue),
                                data:'sign_agreement'.tr) ,
                          )

                        ],
                      ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 34,
            child:
            Center(
              child:Column(
                children: <Widget>[
                  DSTouchable(
                    onPress: signInPhonePage,
                    child: DSText(
                        style: TextStyle(
                            color: DSColors.black,
                            fontSize: CustomTheme.fontSize15,
                            fontWeight: CustomTheme.fontWeightBold
                        ),
                        data:'手机登录'
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: DSText(
                        style: TextStyle(
                          color: DSColors.color_858C96,
                          fontSize: CustomTheme.fontSize10,
                        ),
                        data:'©2021 VPALM TECHNOLOGY Co.,Ltd.'
                    )
                  )

                ],
              ) ,
            )
            )
        ],
      )
    );
  }
}
