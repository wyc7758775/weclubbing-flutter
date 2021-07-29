import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/im_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

///手机登录页面
@GetXRouteGetPage(name: SignPageKeys.signInPhone, binding: SignBinding)
class SignInPhonePage extends GetView<SignController> {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 用户控制器
  final _imController = Get.find<IMController>();

  // String _phone = '18933333333';
  // String _password = '123456';
  String _phone = '13687877147';
  String _password = '123456';

  /// 登录
  void signIn() {
    if (!_signController.isSignIn) {
      _signController.signInWithUsernameAndPassword(
        _phone,
        _password,
      );
    } else {
      Get.toNamed<dynamic>(UserPageKeys.user);
    }
  }

  /// 注销
  void signOut() {
    if (_signController.isSignIn) {
      _signController.signOut();
      _imController.signOutEaseMod();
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
        resizeToAvoidBottomInset:false,
        appBar: DSNavBar(
        title:DSText(
            type: DSTextType.title1,
            style: TextStyle(
                  color: DSColors.black,
              ),
              data:'手机登录'
          ),
      ),
      body: Stack(
        alignment: Alignment.center,
        children:[
          Container(
            child: Flex(
              direction: Axis.vertical,
                children: [
                  Expanded(
                    flex: 1,
                    child: Container(

                    ),

                  ),
                  Expanded(
                    flex: 5,
                    child: Container(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Row(
                                children: <Widget>[
                                  Expanded(
                                    child:Padding(
                                      padding: const EdgeInsets.only(left: 28,bottom: 32),
                                      child:DSText(
                                          style:TextStyle(
                                            color: DSColors.black,
                                            fontWeight: CustomTheme.fontWeightBold,
                                            fontSize: CustomTheme.fontSize15,
                                          ),
                                          data:"手机登录") ,
                                    ),
                                  )
                                ]
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 16,right:16),
                              child: DSFieldTheme(
                                data: DSFieldThemeData(),
                                child: DSField(
                                  value: _phone,
                                  hint: '请输入手机号码',
                                  maxLength: 11,
                                  change: (v) => _phone = v,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 16,right:16,top:16),
                              child: DSFieldTheme(
                                data: DSFieldThemeData(),
                                child: DSField(
                                  //type: DSFieldType.passwordRect,
                                  value: _password,
                                  hint: '请输入账号密码',
                                  maxLength: 11,
                                  change: (v) => _password = v,
                                ),
                              ),
                            ),
                            Row(
                                children: <Widget>[
                                  const Expanded(
                                      child:Text('')
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 16,bottom: 48),
                                    child:DSText(
                                        style:TextStyle(
                                          color: DSColors.color_858C96,
                                          fontSize: CustomTheme.fontSize13,
                                        ),
                                        data:"忘记密码？") ,
                                  ),
                                ]
                            ),
                            Row(
                                children: <Widget>[
                                  Expanded(
                                      child:Padding(
                                        padding:const EdgeInsets.only(left: 16, right: 16),
                                        child:DSButton(
                                          onPress: signIn,
                                          size: DSButtonSize.large,
                                          mainAxisSize: MainAxisSize.max,
                                          type: DSButtonType.primary,
                                          child: Obx(
                                                () => Text(
                                              // 'sign_in'.tr,
                                              (_signController.isSignIn &&
                                                  _userController.userInfo.id != null
                                                  ? _userController.userInfo.nickname
                                                  : 'sign_in'.tr)!,
                                            ),
                                          ),
                                        ),
                                      )
                                  )
                                ]
                            ),
                            Padding(
                              padding:const EdgeInsets.only(top: 16),
                              child:DSTouchable(
                                onPress: signOut,
                                child:Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    DSText(
                                        style:TextStyle(color: DSColors.black),
                                        data:'没有账户？'
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8),
                                      child: DSText(
                                          style:TextStyle(color: DSColors.blue),
                                          data:"立即注册(暂时用来注销)") ,
                                    )

                                  ],
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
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
                      child: DSText(
                          style: TextStyle(
                            color: DSColors.black,
                            fontSize: CustomTheme.fontSize15,
                          ),
                          data:'其他登录方式'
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
        ]
      )
    );
  }
}
