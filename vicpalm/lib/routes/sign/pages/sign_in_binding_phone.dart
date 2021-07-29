import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

///新用户绑定手机页面
@GetXRouteGetPage(name: SignPageKeys.signInBindingPhone, binding: SignBinding)
class SignInBindingPhone extends GetView<SignController> {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 用户控制器
  /// final _userController = Get.find<UserController>();

  String _phone = '';
  String _code = '';

  /// 绑定手机
  void bindingPhone() {
    if (!_signController.isSignIn) {
      _signController.signBindingPhone(
        _phone,
        _code,
      );
    } else {
      Get.toNamed<dynamic>(UserPageKeys.user);
    }
  }

  /// 获取验证码
  void getMessageCode() {
    _signController.getCaptcha(
      _phone
    );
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
        title: DSText(
          data: '手机绑定',
          type: DSTextType.title1,
          style: TextStyle(color: DSColors.black),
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
                    flex: 4,
                    child: Container(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Padding(
                              padding: const EdgeInsets.all(16),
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
                              padding: const EdgeInsets.all(16),
                              child: DSFieldTheme(
                                data: DSFieldThemeData(),
                                child: DSField(
                                  type: DSFieldType.code,
                                  codeClick:getMessageCode,
                                  value: _code,
                                  hint: '请输入验证码',
                                  maxLength: 11,
                                  change: (v) => _code = v,
                                ),
                              ),
                            ),

                            Row(
                                children: <Widget>[
                                  Expanded(
                                      child:Padding(
                                        padding:const EdgeInsets.only(top:20,left: 16, right: 16),
                                        child:DSButton(
                                          onPress: bindingPhone,
                                          size: DSButtonSize.large,
                                          mainAxisSize: MainAxisSize.max,
                                          type: DSButtonType.primary,
                                          child: DSText(
                                            data: '确定',
                                            type: DSTextType.title1,
                                            style: TextStyle(color: DSColors.white),
                                          ),
                                        ),
                                      )
                                  )
                                ]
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
          ]
      )
    );
  }
}
