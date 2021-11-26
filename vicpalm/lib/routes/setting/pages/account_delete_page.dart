import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/account_delete_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/account_delete_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/count_down/count_down.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/account_delete_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: SettingPageKeys.accountDelete, binding: AccountDeleteBinding)
class AccountDeletePage extends GetView<AccountDeleteController> {
  ///
  const AccountDeletePage({Key? key}) : super(key: key);

  ///
  static const list = ['注销的账户', '验证码', '提交并注销'];

  /// 控制器
  AccountDeleteController get _accountDeleteController => controller;

  /// 用户详情
  UserInfoResponseData get userInfo => Get.find<UserController>().userInfo;

  @override
  Widget build(BuildContext context) {
    _accountDeleteController.phoneString(userInfo.phone);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DSNavBar(
          title: Text("账户注销",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),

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
                        height: index == 1 ? 40 : 0.5,
                      );
                    },
                    itemBuilder: (context, index) {
                      return index == 2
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
                                      if (_accountDeleteController
                                                  .phoneString.value.length ==
                                              0 ||
                                          _accountDeleteController
                                                  .phoneString.value ==
                                              "") {
                                        DSToast.show(text: "请输入手机号");
                                        return;
                                      } else if (_accountDeleteController
                                                  .phoneString.value.length >
                                              0 &&
                                          _accountDeleteController
                                                  .phoneString.value.length <
                                              11) {
                                        DSToast.show(text: "手机号不正确");
                                        return;
                                      } else if (_accountDeleteController
                                                  .code.value.length ==
                                              0 ||
                                          _accountDeleteController.code.value ==
                                              "") {
                                        DSToast.show(text: "请输入验证码");
                                        return;
                                      }

                                      DSDialog.show(
                                          titleText: "账户注销提醒",
                                          labelText: "是否确定注销账号，注销不可逆，请谨慎操作",
                                          confirmText: "坚持注销",
                                          onConfirm: () {
                                            final _toastCancel = DSToast.show(
                                                type: DSToastType.loading,
                                                text: '正在注销……');
                                            Timer(Duration(seconds: 2), () {
                                              print("2秒后执行");
                                              _toastCancel();

                                              _accountDeleteController
                                                  .deleteAccountAction(
                                                      captcha:
                                                          _accountDeleteController
                                                              .code.value,
                                                      pin:
                                                          _accountDeleteController
                                                              .psw.value,
                                                      phone:
                                                          _accountDeleteController
                                                              .phoneString
                                                              .value,
                                                      block: (dynamic v) {
                                                        // Get.find<SignController>().signOut().then((value) => Get.back<void>());
                                                        Get.find<
                                                                SignController>()
                                                            .signOut()
                                                            .then(
                                                              (value) {},
                                                            );
                                                        Navigator.pop(
                                                            context, "我是返回值");
                                                        Navigator.pop(
                                                            context, "我是返回值");
                                                        Navigator.pop(
                                                            context, "我是返回值");
                                                        Navigator.pop(
                                                            context, "我是返回值");
                                                      });
                                            });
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
                                      width: 75,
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
                                                      80 -
                                                      10 -
                                                      80
                                                  : MediaQuery.of(context)
                                                          .size
                                                          .width -
                                                      24 -
                                                      80 -
                                                      10,
                                              height: 45,
                                              child: TextField(
                                                onChanged: (String text) => {
                                                  print(text),
                                                  //tapAction(index, context)
                                                  if (index == 0)
                                                    {
                                                      _accountDeleteController
                                                          .phoneString(text),
                                                    }
                                                  else if (index == 1)
                                                    {
                                                      _accountDeleteController
                                                          .code(text),
                                                    }
                                                  else if (index == 2)
                                                    {
                                                      _accountDeleteController
                                                          .psw(text),
                                                    }
                                                  else if (index == 3)
                                                    {
                                                      _accountDeleteController
                                                          .psw2(text),
                                                    }
                                                },
                                                textAlignVertical:
                                                    TextAlignVertical.center,
                                                // key: tfKey ,
                                                maxLength: index == 0
                                                    ? 11
                                                    : index == 1
                                                        ? 6
                                                        : 20,
                                                keyboardType: index <= 1
                                                    ? TextInputType.phone
                                                    : TextInputType
                                                        .emailAddress,
                                                decoration: InputDecoration(
                                                    counterText: "",
                                                    hintText: index == 0
                                                        ? userInfo.phone
                                                        : "",
                                                    border: InputBorder.none,
                                                    enabledBorder:
                                                        UnderlineInputBorder(
                                                      borderSide: BorderSide(
                                                          color: Colors.white),
                                                    ),
                                                    focusedBorder:
                                                        UnderlineInputBorder(
                                                      borderSide: BorderSide(
                                                          color: Colors.white),
                                                    )),
                                              ),
                                            ),
                                            index == 1
                                                ? GestureDetector(
                                                    onTap: () {
                                                      if (_accountDeleteController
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
                                                            "https://www.vicpalm.com/weclubbing/remote/personal/profile/delete/apply/phone/captcha/client";
                                                      } else {
                                                        //debug
                                                        url =
                                                            "https://test.vicpalm.com/weclubbing/remote/personal/profile/delete/apply/phone/captcha/client";
                                                      }

                                                      if (_accountDeleteController
                                                              .phoneString
                                                              .value
                                                              .length ==
                                                          0) {
                                                        DSToast.show(
                                                            text: "请输入手机号！");
                                                        return;
                                                      } else if (_accountDeleteController
                                                              .phoneString
                                                              .value
                                                              .length !=
                                                          11) {
                                                        DSToast.show(
                                                            text: "输入的手机号码错误！");
                                                        return;
                                                      }
                                                      _accountDeleteController
                                                          .phoneCaptchaClientAction(
                                                              key: _accountDeleteController
                                                                  .rsaEncryptedSalt16!,
                                                              url: _accountDeleteController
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
                                                        return (!_accountDeleteController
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
                                                                            _accountDeleteController.countDownDuration,
                                                                        textStyle: TextStyle(
                                                                            color: Color(0xff2F95FB),
                                                                            //设置字体颜色
                                                                            fontSize: CustomTheme.fontSize12,
                                                                            fontFamily: CustomTheme.fontFamily //设置字体大小ß
                                                                            ),
                                                                        onChange:
                                                                            (value) {},
                                                                        onFinished:
                                                                            _accountDeleteController.finishCountDown,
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
                                              75 -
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
