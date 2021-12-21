import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/ac_action_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/ac_action_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/count_down/count_down.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/ac_action_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: SettingPageKeys.settingPhoneAuthenticationAction,
    binding: AcActionBinding)
class SettingPhoneAuthenticationActionPage extends GetView<AcActionController> {
  ///
  const SettingPhoneAuthenticationActionPage({Key? key}) : super(key: key);

  /// 设置控制器
  AcActionController get _acActionController => controller;

  /// 用户详情
  UserInfoResponseData get userInfo => Get.find<UserController>().userInfo;

  @override
  Widget build(BuildContext context) {
    _acActionController.phoneString(userInfo.phone);
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 2), () {
      print("2秒后执行");
      _toastCancel();
    });
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("更换手机号",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      body: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus!.unfocus();
        },
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: 12,
              ),
              Container(
                color: Colors.white,
                height: 48,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(
                      width: 12,
                    ),
                    Container(
                      width: 80,
                      child: const Text("中国+86",
                          style: TextStyle(
                            color: Color(0xff27292B), //设置字体颜色
                            fontSize: 16,
                            // fontFamily: CustomTheme.fontFamily //设置字体大小ß
                          )),
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width - 24 - 80,
                      height: 40,
                      child: TextField(
                        keyboardType: TextInputType.phone,
                        onChanged: (String text) => {
                          print(text),
                          _acActionController.phoneString(text)
                        },
                        controller: TextEditingController(
                            text: userInfo.phone.toString()),
                        enabled: true,
                        maxLength: 11,
                        textAlign: TextAlign.left,
                        style: const TextStyle(
                          color: Colors.black, //设置字体颜色
                          fontSize: 14, //设置字体大小
                        ),
                        obscureText: false,
                        decoration: InputDecoration(
                            counterText: "",
                            hintText: "请输入手机号",
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                                borderSide: BorderSide.none),
                            enabledBorder: const UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.transparent),
                            ),
                            focusedBorder: const UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.transparent),
                            )),
                      ),
                    )
                  ],
                ),
              ),
              Container(
                height: 1,
                color: Color(0xffF1F2F5),
              ),
              // const SizedBox(
              //   height: 20,
              // ),
              Container(
                color: Colors.white,
                height: 48,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(
                      width: 12,
                    ),
                    Container(
                      width: 80,
                      child: const Text("验证码",
                          style: TextStyle(
                            color: Color(0xff27292B), //设置字体颜色
                            fontSize: 16,
                            // fontFamily: CustomTheme.fontFamily //设置字体大小ß
                          )),
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width - 24 - 80 - 80,
                      height: 40,
                      child: TextField(
                        keyboardType: TextInputType.number,
                        onChanged: (String text) =>
                            {print(text), _acActionController.code(text)},
                        // controller:
                        // TextEditingController(
                        //     text:"请输入验证码"
                        //     ),
                        enabled: true,
                        maxLength: 6,
                        textAlign: TextAlign.left,
                        style: const TextStyle(
                          color: Colors.black, //设置字体颜色
                          fontSize: 14, //设置字体大小
                        ),
                        obscureText: false,
                        decoration: InputDecoration(
                            counterText: "",
                            hintText: "请输入手机验证码",
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                                borderSide: BorderSide.none),
                            enabledBorder: const UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.transparent),
                            ),
                            focusedBorder: const UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.transparent),
                            )),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        if (_acActionController.isCountDown) {
                          return;
                        }

                        FocusManager.instance.primaryFocus!.unfocus();
                        print("获取验证码");

                        ///https://DOMAIN/weclubbing/remote/personal/cert/captcha/client
                        /// DOMAIN = isDebug ? "test.vicpalm.com":"www.vicpalm.com"
                        String url;
                        if (kReleaseMode) {
                          //
                          //release
                          url =
                              "https://www.vicpalm.com/weclubbing/remote/personal/cert/captcha/client";
                        } else {
                          //debug
                          url =
                              "https://test.vicpalm.com/weclubbing/remote/personal/cert/captcha/client";
                        }

                        if (_acActionController.phoneString.value.length == 0) {
                          DSToast.show(text: "请输入手机号！");
                          return;
                        } else if (_acActionController
                                .phoneString.value.length !=
                            11) {
                          DSToast.show(text: "输入的手机号码错误！");
                          return;
                        }
                        _acActionController.phoneCaptchaClientAction(
                            key: _acActionController.rsaEncryptedSalt16!,
                            url: _acActionController
                                .salt16EncryptorEncrypt(url));
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Container(
                          alignment: Alignment.center,
                          color: Colors.white,
                          width: 80,
                          height: 30,
                          child: Obx(() {
                            return (!_acActionController.isCountDown) == true
                                ? Text("获取验证码",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Color(0xff2E6DFF), //设置字体颜色
                                      fontSize: 12,
                                      // fontFamily:
                                      //     CustomTheme.fontFamily //设置字体大小ß
                                    ))
                                : Row(
                                    children: [
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Container(
                                        // color: Colors.red,
                                        width: 24,
                                        alignment: Alignment.center,
                                        child: DSCountdown(
                                          duration: _acActionController
                                              .countDownDuration,
                                          textStyle: TextStyle(
                                            color: Color(0xff2E6DFF), //设置字体颜色
                                            fontSize: 12,
                                            // fontFamily:
                                            //     CustomTheme.fontFamily //设置字体大小ß
                                          ),
                                          onChange: (value) {},
                                          onFinished: _acActionController
                                              .finishCountDown,
                                        ),
                                      ),
                                      Text("s后重试",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: Color(0xff2E6DFF), //设置字体颜色
                                            fontSize: 12,
                                            // fontFamily:
                                            //     CustomTheme.fontFamily //设置字体大小ß
                                          ))
                                    ],
                                  );
                          }),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              GestureDetector(
                onTap: () {
                  FocusManager.instance.primaryFocus!.unfocus();

                  if (_acActionController.phoneString.value.length == 0) {
                    DSToast.show(text: "请输入手机号！");
                    return;
                  } else if (_acActionController.code.value.length == 0) {
                    DSToast.show(text: "请输入验证码！");
                    return;
                  }
                  _acActionController.phoneAcAction(
                      phone: _acActionController.phoneString.value,
                      captcha: _acActionController.code.value,
                      block: (dynamic v) {
                        Navigator.pop(context, "我是返回值");
                      });
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Container(
                    alignment: Alignment.center,
                    color: Color(0xff2E6DFF),
                    width: MediaQuery.of(context).size.width - 24,
                    height: 44,
                    child: const Text("认证",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: CustomTheme.white, //设置字体颜色
                          fontSize: 15,
                          // fontFamily: CustomTheme.fontFamily //设置字体大小ß
                        )),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
