import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

///手机注册页面
@GetXRouteGetPage(name: SignPageKeys.signUpPhone, binding: SignBinding)
class SignUpPhone extends StatefulWidget {
  @override
  _SignInPhoneRegister createState() => _SignInPhoneRegister();
}

class _SignInPhoneRegister extends State<SignUpPhone> {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  String _phone = '';
  String _code = '';
  String _password1 = '';
  String _password2 = '';

  bool nexStep = false;

  final _touchAble = false.obs;
  final _touchPassWAble = false.obs;

  @override
  void initState() {
    super.initState();
    // _signController.registerOrPassword = false;
  }

  /// 获取验证码
  void getMessageCode() {
    // _signController.getRegisterCaptcha(_phone);
  }

  /// 下一步
  void nextStep() {
    if (_touchAble.value == true) {
      // _signController.validRegisterCaptcha(_phone, _code);
    } else {
      DSToast.show(text: '请填正确写手机和验证码');
    }
  }

  /// 提交注册
  void submitRegister() {
    if (_touchPassWAble.value == true) {
      if (_password1 != _password2) {
        DSToast.show(text: '两次填写密码不一致');
        return;
      }
      // _signController.register(_password1);
    } else {
      DSToast.show(text: '请填写账号密码');
    }
  }

  /// 返回
  void back() {
    Get.back<dynamic>();
  }

  dynamic changePhone(String v) {
    _phone = v;
    if (_phone != '' && _code != '') {
      _touchAble.value = true;
    } else {
      _touchAble.value = false;
    }
  }

  dynamic changeCode(String v) {
    _code = v;
    if (_phone != '' && _code != '') {
      _touchAble.value = true;
    } else {
      _touchAble.value = false;
    }
  }

  dynamic changePassword(String v) {
    _password1 = v;
    if (_password1 != '' && _password2 != '') {
      _touchPassWAble.value = true;
    } else {
      _touchPassWAble.value = false;
    }
  }

  dynamic changePasswordConfirm(String v) {
    _password2 = v;
    if (_password1 != '' && _password2 != '') {
      _touchPassWAble.value = true;
    } else {
      _touchPassWAble.value = false;
    }
  }

  /// 跳转协议
  void agreementPage() {}

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: const DSNavBar(),
        body: Stack(alignment: Alignment.center, children: [
          Container(
            child: Flex(
              direction: Axis.vertical,
              children: [
                Container(
                  height: (MediaQuery.of(context).size.height - 350) * 0.3,
                ),
                Container(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Row(children: <Widget>[
                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.only(left: 28, bottom: 32),
                              child: DSText(
                                  style: TextStyle(
                                    color: DSColors.black,
                                    fontWeight: CustomTheme.fontWeightBold,
                                    fontSize: CustomTheme.fontSize15,
                                  ),
                                  data: "用户注册"),
                            ),
                          )
                        ]),
                        Obx(() => Offstage(
                              // offstage: _signController.registerOrPassword,
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(left: 16, right: 16),
                                child: DSFieldTheme(
                                  data: DSFieldThemeData(),
                                  child: DSField(
                                    value: _phone,
                                    hint: '请输入手机号码',
                                    maxLength: 11,
                                    change: changePhone,
                                  ),
                                ),
                              ),
                            )),
                        Obx(() => Offstage(
                              // offstage: _signController.registerOrPassword,
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: DSFieldTheme(
                                  data: DSFieldThemeData(),
                                  child: DSField(
                                    type: DSFieldType.code,
                                    // codeClick: getMessageCode,
                                    value: _code,
                                    hint: '请输入验证码',
                                    maxLength: 11,
                                    change: changeCode,
                                  ),
                                ),
                              ),
                            )),
                        Obx(() => Offstage(
                              // offstage: !_signController.registerOrPassword,
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(left: 16, right: 16),
                                child: DSFieldTheme(
                                  data: DSFieldThemeData(),
                                  child: DSField(
                                    value: _password1,
                                    hint: '输入密码',
                                    maxLength: 11,
                                    change: changePassword,
                                  ),
                                ),
                              ),
                            )),
                        Obx(() => Offstage(
                              // offstage: !_signController.registerOrPassword,
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: DSFieldTheme(
                                  data: DSFieldThemeData(),
                                  child: DSField(
                                    value: _password2,
                                    hint: '确认密码',
                                    maxLength: 11,
                                    change: changePasswordConfirm,
                                  ),
                                ),
                              ),
                            )),
                        Obx(() => Offstage(
                              // offstage: _signController.registerOrPassword,
                              child: Row(children: <Widget>[
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 16, right: 16),
                                    child: Obx(() => DSButtonTheme(
                                        data: DSButtonThemeData(
                                          buttonLargeSizeHeight: 48,
                                          buttonPrimaryTypeBackgroundColor:
                                              _touchAble.value
                                                  ? DSColors.blue
                                                  : DSColors.black9,
                                          buttonPrimaryTypeColor:
                                              DSColors.white,
                                        ),
                                        child: DSButton(
                                          onPress: nextStep,
                                          size: DSButtonSize.large,
                                          mainAxisSize: MainAxisSize.max,
                                          type: DSButtonType.primary,
                                          child: DSText(
                                              style: TextStyle(
                                                  color: DSColors.white),
                                              data: "下一步"),
                                        ))),
                                  ),
                                )
                              ]),
                            )),
                        Obx(() => Offstage(
                              // offstage: !_signController.registerOrPassword,
                              child: Row(children: <Widget>[
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 16, right: 16),
                                    child: Obx(() => DSButtonTheme(
                                        data: DSButtonThemeData(
                                          buttonLargeSizeHeight: 48,
                                          buttonPrimaryTypeBackgroundColor:
                                              _touchPassWAble.value
                                                  ? DSColors.blue
                                                  : DSColors.black9,
                                          buttonPrimaryTypeColor:
                                              DSColors.white,
                                        ),
                                        child: DSButton(
                                          onPress: submitRegister,
                                          size: DSButtonSize.large,
                                          mainAxisSize: MainAxisSize.max,
                                          type: DSButtonType.primary,
                                          child: DSText(
                                              style: TextStyle(
                                                  color: DSColors.white),
                                              data: "注册"),
                                        ))),
                                  ),
                                )
                              ]),
                            )),
                        Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: DSTouchable(
                            onPress: agreementPage,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                DSText(
                                    style: TextStyle(color: DSColors.black),
                                    data: '注册即代表同意？'),
                                Padding(
                                  padding: const EdgeInsets.only(left: 8),
                                  child: DSText(
                                      style: TextStyle(color: DSColors.blue),
                                      data: "“用户协议”"),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
              bottom: 34,
              child: Center(
                child: Column(
                  children: <Widget>[
                    DSTouchable(
                      child: DSText(
                          style: TextStyle(
                            color: DSColors.black,
                            fontSize: CustomTheme.fontSize15,
                          ),
                          data: '其他登录方式'),
                    ),
                    Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: DSText(
                            style: TextStyle(
                              color: DSColors.color_858C96,
                              fontSize: CustomTheme.fontSize10,
                            ),
                            data: '©2021 VPALM TECHNOLOGY Co.,Ltd.'))
                  ],
                ),
              ))
        ]));
  }
}
