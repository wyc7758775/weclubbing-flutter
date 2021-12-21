import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/pay_psw_retrieve_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/pay_psw_retrieve_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/pay_psw_retrieve_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: SettingPageKeys.settingResetPayPassword,
    binding: PayPswRetrievePageBinding)
class SettingResetPayPasswordPage extends GetView<dynamic> {
  // const PayPswRetrievePage({Key? key}) : super(key: key);
  static const list = ['手机号', '验证码', "支付密码", "确认密码", '重置密码'];
  final _payPswRetrieveController = Get.find<PayPswRetrieveController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color_white,
      appBar: const DSNavBar(titleText: '支付设置'),
      body:
          // Center(
          //   child:
          GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus!.unfocus();
        },
        child: Column(
          children: [
            Expanded(
                child: ListView.separated(
                    padding: EdgeInsets.only(top: 50),
                    itemCount: list.length,
                    separatorBuilder: (context, index) {
                      return Container(
                        color: Colors.white,
                        height: index == 3 ? 40 : 0.5,
                      );
                    },
                    itemBuilder: (context, index) {
                      return index == 4
                          ? Padding(
                              padding: EdgeInsets.only(left: 12.0, right: 12.0),
                              child: Container(
                                // margin: EdgeInsets.only(top: 50),
                                width: MediaQuery.of(context).size.width - 24,
                                height: 40,
                                color: Colors.white,
                                child: ElevatedButton(
                                    // color: Colors.blue,
                                    onPressed: () {
                                      FocusManager.instance.primaryFocus!
                                          .unfocus();
                                      if (_payPswRetrieveController
                                                  .phoneString.value.length ==
                                              0 ||
                                          _payPswRetrieveController
                                                  .phoneString.value ==
                                              "") {
                                        DSToast.show(text: "请输入手机号");
                                        return;
                                      } else if (_payPswRetrieveController
                                                  .phoneString.value.length >
                                              0 &&
                                          _payPswRetrieveController
                                                  .phoneString.value.length <
                                              11) {
                                        DSToast.show(text: "手机号不正确");
                                        return;
                                      } else if (_payPswRetrieveController
                                                  .code.value.length ==
                                              0 ||
                                          _payPswRetrieveController
                                                  .code.value ==
                                              "") {
                                        DSToast.show(text: "请输入验证码");
                                        return;
                                      } else if (_payPswRetrieveController
                                                  .psw.value.length ==
                                              0 ||
                                          _payPswRetrieveController.psw.value ==
                                              "") {
                                        DSToast.show(text: "请输入密码");
                                        return;
                                      } else if (_payPswRetrieveController
                                                  .psw2.value.length ==
                                              0 ||
                                          _payPswRetrieveController
                                                  .psw2.value ==
                                              "") {
                                        DSToast.show(text: "请确认密码");
                                        return;
                                      } else if (_payPswRetrieveController
                                              .psw.value !=
                                          _payPswRetrieveController
                                              .psw2.value) {
                                        DSToast.show(text: "新密码不一致");
                                        return;
                                      }
                                      _payPswRetrieveController
                                          .reSetPayPswAction(
                                              captcha: _payPswRetrieveController
                                                  .code.value,
                                              pin: _payPswRetrieveController
                                                  .psw.value,
                                              block: (dynamic v) {
                                                Navigator.pop(context, "我是返回值");
                                                Navigator.pop(context, "我是返回值");
                                              });
                                    },

                                    // =>
                                    //     Navigator.pop(context, "我是返回值"),
                                    child: Text(list[index],
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14.0)),
                                    style: ButtonStyle(
                                      backgroundColor:
                                          MaterialStateProperty.all(
                                              Colors.blue),
                                      //背景颜色
                                      foregroundColor:
                                          MaterialStateProperty.all(
                                              Colors.black),
                                      //字体颜色
                                      overlayColor: MaterialStateProperty.all(
                                          Color(0xffffffff)),
                                      // 高亮色
                                      shadowColor: MaterialStateProperty.all(
                                          Color(0xffffffff)),
                                      //阴影颜色
                                      elevation: MaterialStateProperty.all(0),
                                      //阴影值
                                      textStyle: MaterialStateProperty.all(
                                          TextStyle(fontSize: 12)),
                                      //字体
                                      side: MaterialStateProperty.all(
                                          BorderSide(
                                              width: 1,
                                              color: Color(0xffCAD0DB))),
                                      //边框
                                      shape: MaterialStateProperty.all(
                                          const StadiumBorder(
                                              side: BorderSide(
                                        //设置 界面效果
                                        style: BorderStyle.solid,
                                        color: Color(0xffFF7F24),
                                      ))), //圆角弧度
                                    )),
                              ),
                            )
                          : Container(
                              color: Colors.white,
                              height: 48,
                              child: Padding(
                                padding: EdgeInsets.only(left: 12, right: 12),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 60,
                                      color: Colors.white,
                                      child: Text(list[index],
                                          style: const TextStyle(
                                            color: Color(0xff37424D), //设置字体颜色
                                            fontSize: 14, //设置字体大小
                                          ),
                                          textAlign: TextAlign.left),
                                    ),
                                    const SizedBox(width: 10),
                                    Column(
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              color: Colors.white,
                                              width: index == 1
                                                  ? MediaQuery.of(context)
                                                          .size
                                                          .width -
                                                      24 -
                                                      65 -
                                                      10 -
                                                      80
                                                  : MediaQuery.of(context)
                                                          .size
                                                          .width -
                                                      24 -
                                                      65 -
                                                      10,
                                              height: 45,
                                              child: TextField(
                                                onChanged: (String text) => {
                                                  print(text),
                                                  //tapAction(index, context)
                                                  if (index == 0)
                                                    {
                                                      _payPswRetrieveController
                                                          .phoneString(text),
                                                    }
                                                  else if (index == 1)
                                                    {
                                                      _payPswRetrieveController
                                                          .code(text),
                                                    }
                                                  else if (index == 2)
                                                    {
                                                      _payPswRetrieveController
                                                          .psw(text),
                                                    }
                                                  else if (index == 3)
                                                    {
                                                      _payPswRetrieveController
                                                          .psw2(text),
                                                    }
                                                },
                                                textAlignVertical:
                                                    TextAlignVertical.center,
                                                // key: tfKey ,
                                                obscureText:
                                                    index > 1 ? true : false,
                                                maxLength: index == 0
                                                    ? 11
                                                    : index == 1
                                                        ? 6
                                                        : 30,
                                                keyboardType: index <= 1
                                                    ? TextInputType.phone
                                                    : TextInputType
                                                        .emailAddress,
                                                decoration:
                                                    const InputDecoration(
                                                        counterText: "",
                                                        //hintText: "this.dic String",
                                                        border:
                                                            InputBorder.none,
                                                        enabledBorder:
                                                            UnderlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                                  color: Colors
                                                                      .white),
                                                        ),
                                                        focusedBorder:
                                                            UnderlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                                  color: Colors
                                                                      .white),
                                                        )),
                                              ),
                                            ),
                                            index == 1
                                                ? GestureDetector(
                                                    onTap: () {
                                                      if (_payPswRetrieveController
                                                          .isCountDown) {
                                                        return;
                                                      }

                                                      FocusManager.instance
                                                          .primaryFocus!
                                                          .unfocus();
                                                      print("获取验证码");

                                                      ///https://DOMAIN/weclubbing/remote/personal/cert/captcha/client
                                                      /// DOMAIN = isDebug ? "test.vicpalm.com":"www.vicpalm.com"
                                                      String url;
                                                      if (kReleaseMode) {
                                                        //
                                                        //release
                                                        url =
                                                            "https://www.vicpalm.com/weclubbing/remote/personal/pin/reset/captcha/client";
                                                      } else {
                                                        //debug
                                                        url =
                                                            "https://test.vicpalm.com/weclubbing/remote/personal/pin/reset/captcha/client";
                                                      }

                                                      if (_payPswRetrieveController
                                                              .phoneString
                                                              .value
                                                              .length ==
                                                          0) {
                                                        DSToast.show(
                                                            text: "请输入手机号！");
                                                        return;
                                                      } else if (_payPswRetrieveController
                                                              .phoneString
                                                              .value
                                                              .length !=
                                                          11) {
                                                        DSToast.show(
                                                            text: "输入的手机号码错误！");
                                                        return;
                                                      }
                                                      _payPswRetrieveController
                                                          .phoneCaptchaClientAction(
                                                              key: _payPswRetrieveController
                                                                  .rsaEncryptedSalt16!,
                                                              url: _payPswRetrieveController
                                                                  .salt16EncryptorEncrypt(
                                                                      url));
                                                    },
                                                    child: Container(
                                                      width: 80,
                                                      height: 28,
                                                      decoration: BoxDecoration(
                                                        border: new Border.all(
                                                          color: Color(
                                                              0xff2F95FB), //边框颜色
                                                          width: 1, //边框宽度
                                                        ),
                                                        // 边色与边宽度
                                                        color: Colors.white,
                                                        // 底色
                                                        // boxShadow: [
                                                        //   BoxShadow(
                                                        //     blurRadius: 2, //阴影范围
                                                        //     spreadRadius: 1, //阴影浓度
                                                        //     color: Colors.grey, //阴影颜色
                                                        //   ),
                                                        // ],
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                19), // 圆角也可控件一边圆角大小
                                                        //borderRadius: BorderRadius.only(
                                                        //  topRight: Radius.circular(10),
                                                        // bottomRight: Radius.circular(10)) //单独加某一边圆角
                                                      ),
                                                      alignment:
                                                          Alignment.center,
                                                      // color: Color(0xffffffff),
                                                      child: Obx(() {
                                                        return (!_payPswRetrieveController
                                                                    .isCountDown) ==
                                                                true
                                                            ? Text("获取验证码",
                                                                style: const TextStyle(
                                                                    color: Color(
                                                                        0xff2F95FB),
                                                                    fontSize:
                                                                        12.0),
                                                                maxLines: 1,
                                                                textAlign:
                                                                    TextAlign
                                                                        .left)
                                                            : Container(
                                                                child: Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    // SizedBox(
                                                                    //   width: 5,
                                                                    // ),
                                                                    Container(
                                                                      // color: Colors.red,
                                                                      width: 20,
                                                                      alignment:
                                                                          Alignment
                                                                              .center,
                                                                      child:
                                                                          DSCountdown(
                                                                        duration:
                                                                            _payPswRetrieveController.countDownDuration,
                                                                        textStyle: TextStyle(
                                                                            color: Color(0xff2F95FB),
                                                                            //设置字体颜色
                                                                            fontSize: CustomTheme.fontSize12,
                                                                            fontFamily: CustomTheme.fontFamily //设置字体大小ß
                                                                            ),
                                                                        onChange:
                                                                            (value) {},
                                                                        onFinished:
                                                                            _payPswRetrieveController.finishCountDown,
                                                                      ),
                                                                    ),
                                                                    Text("s后重试",
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: TextStyle(
                                                                            color: Color(0xff2F95FB),
                                                                            //设置字体颜色
                                                                            fontSize: CustomTheme.fontSize12,
                                                                            fontFamily: CustomTheme.fontFamily //设置字体大小ß
                                                                            )),
                                                                  ],
                                                                ),
                                                              );
                                                      }),
                                                      // style: ButtonStyle(
                                                      //   backgroundColor:
                                                      //   MaterialStateProperty.all(Colors.white),
                                                      //   //背景颜色
                                                      //   foregroundColor:
                                                      //   MaterialStateProperty.all(Color(0xff2F95FB)),
                                                      //   //阴影颜色
                                                      //   elevation: MaterialStateProperty.all(0),
                                                      //   //阴影值
                                                      //   textStyle: MaterialStateProperty.all(
                                                      //       TextStyle(fontSize: 8)),
                                                      //   //字体
                                                      //   side: MaterialStateProperty.all(BorderSide(
                                                      //       width: 1, color: Color(0xff2F95FB))),
                                                      //   //边框
                                                      //   shape: MaterialStateProperty.all(
                                                      //       const StadiumBorder(
                                                      //           side: BorderSide(
                                                      //             //设置 界面效果
                                                      //             style: BorderStyle.solid,
                                                      //             color: Color(0xff2F95FB),
                                                      //           ))), //圆角弧度
                                                      // )
                                                    ),
                                                  )
                                                : SizedBox()
                                          ],
                                        ),
                                        Container(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width -
                                              24 -
                                              60 -
                                              10,
                                          height: 0.5,
                                          color: Color(0xffEEEEEE),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                      //Text("${index}");
                    })),
          ],
        ),
      ),
      // ),
    );
  }

  void tapAction(int index, BuildContext context) {}
}
