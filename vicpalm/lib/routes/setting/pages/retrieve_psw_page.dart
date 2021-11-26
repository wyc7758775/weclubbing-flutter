import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/retrieve_psw_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/retrieve_psw_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/pages/setting_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/count_down/count_down.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/retrieve_psw_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: SettingPageKeys.pswRetrieve, binding: RetrievePswPageBinding)
class RetrievePswPage extends GetView<RetrievePswController> {
  ///
  const RetrievePswPage({Key? key}) : super(key: key);

  RetrievePswController get _retrievePswController => controller;

  ///
  static const list = ['认证手机', '请输入验证码', '请输入登录密码', '请输入确认密码', '重置密码'];

  ///
  static final codeShow = false.obs;

  /// 用户详情
  UserInfoResponseData get userInfo => Get.find<UserController>().userInfo;

  @override
  Widget build(BuildContext context) {
    _retrievePswController.phoneString(userInfo.phone.toString());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DSNavBar(
          title: Text("设置",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
//       AppBar(
//         title: const Text("",style: TextStyle(
//           color: Colors.black,//设置字体颜色
//           fontSize: 20,//设置字体大小
//         )),
//         leading: IconButton(
//           icon: const Icon(
//             Icons.arrow_back_ios,
//             color: Colors.black,
//           ),
//           onPressed: () =>
//               // Navigator.pushAndRemoveUntil<dynamic>(context, MaterialPageRoute<dynamic>(builder: (context) => UserInfoPage()), (route) => route == null),
//               // Navigator.pop(context, "我是返回值"),
//             // Navigator.popUntil(context,  ModalRoute.withName('/settingPage')),
// // Get.back<dynamic>(id: 2),
// //             Navigator.popUntil(context, ModalRoute.withName("PswChangePageName")),
// //             Navigator.pushAndRemoveUntil(newRoute, ModalRoute.withName("PswChangePageName")),
//           Get.back<dynamic>(),
//           // Navigator.of(context)..pop()..pop();
//         ),
//         shadowColor: Colors.white,
//         backgroundColor: Colors.white,
//         centerTitle: true,
//       ),
      body:

          // Center(
          //   child:
          GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus!.unfocus();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //顶部空白处
            const SizedBox(height: 30),
            Row(children: [
              SizedBox(width: 12),
              const Text("重置密码",
                  style: TextStyle(color: Colors.black, fontSize: 20.0))
            ]),
            //中间空白处
            SizedBox(height: 30),
            //列表
            Expanded(
                child: ListView.separated(
                    padding: EdgeInsets.only(top: 0),
                    itemCount: list.length,
                    separatorBuilder: (context, index) {
                      return Container(
                        color: Colors.white,
                        height: index == 3 ? 40 : 0.5,
                      );
                    },
                    itemBuilder: (context, index) {
                      /*加载到底部时且集合数量小于100的话，获取更多数据*/
                      if (index == list.length - 1 && list.length < 100) {
                        _getMoreData(index);
                      }
                      return index == 4
                          ? Padding(
                              //底部按钮
                              padding: EdgeInsets.only(left: 12.0, right: 12.0),
                              child: Container(
                                // margin: EdgeInsets.only(top: 50),
                                // width: MediaQuery.of(context).size.width - 100,
                                height: 40,
                                child: ElevatedButton(
                                    // color: Colors.blue,
                                    // onPressed: (){
                                    //     // Navigator.pop(context, "我是返回值"),
                                    //   // Get.offAll<dynamic>(SettingPageKeys.setting);
                                    //   // Get.removeRoute<dynamic>(SettingPageKeys.pswRetrieve);
                                    //   // Get.offAndToNamed<dynamic>(SettingPageKeys.setting);
                                    //   Get.back<dynamic>();
                                    //   Get.back<dynamic>();//Get.offAndToNamed无效返回两个页面，重复Get.back<dynamic>()为了在密码重置成功返回到设置页面
                                    //   // Get.offAllNamed<dynamic>(SettingPageKeys.setting);
                                    //   // Get.offAllNamed<dynamic>(CardPageKeys.card);
                                    //   // Get.toNamed<dynamic>(SettingPageKeys.setting);
                                    //
                                    //   },

                                    onPressed: () {
                                      FocusManager.instance.primaryFocus!
                                          .unfocus();
                                      // if (_retrievePswController.phoneString.value.length==0||_retrievePswController.phoneString.value=="") {
                                      //   DSToast.show(text:  "请输入手机号");
                                      //   return;
                                      // }else if (_retrievePswController.phoneString.value.length>0&&_retrievePswController.phoneString.value.length<11) {
                                      //   DSToast.show(text:  "手机号不正确");
                                      //   return;
                                      // } else
                                      if (_retrievePswController
                                                  .code.value.length ==
                                              0 ||
                                          _retrievePswController.code.value ==
                                              "") {
                                        DSToast.show(text: "请输入验证码");
                                        return;
                                      } else if (_retrievePswController
                                                  .psw.value.length ==
                                              0 ||
                                          _retrievePswController.psw.value ==
                                              "") {
                                        DSToast.show(text: "请输入密码");
                                        return;
                                      } else if (_retrievePswController
                                                  .psw2.value.length ==
                                              0 ||
                                          _retrievePswController.psw2.value ==
                                              "") {
                                        DSToast.show(text: "请确认密码");
                                        return;
                                      } else if (_retrievePswController
                                              .psw.value !=
                                          _retrievePswController.psw2.value) {
                                        DSToast.show(text: "新密码不一致");
                                        return;
                                      }
                                      _retrievePswController
                                          .reSetLoginPswByCodeAction(
                                              captcha: _retrievePswController
                                                  .code.value,
                                              password: _retrievePswController
                                                  .psw.value,
                                              phone: _retrievePswController
                                                  .phoneString.value,
                                              block: (dynamic v) {
                                                Navigator.pop(context, "我是返回值");
                                                Navigator.pop(context, "我是返回值");
                                              });
                                    },

                                    // Navigator.popUntil(context,  ModalRoute.withName(SettingPageKeys.setting)),
                                    child: Text(list[index],
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14.0)),
                                    // shape: const RoundedRectangleBorder(
                                    //     side: BorderSide.none,
                                    //     borderRadius:
                                    //     BorderRadius.all(Radius.circular(20))),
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
                          : InkWell(
                              onTap: () => tapAction(index, context),
                              child: Container(
                                color: Colors.white,
                                height: 48,
                                width: MediaQuery.of(context).size.width,
                                child: Padding(
                                  padding: EdgeInsets.only(right: 12),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            // SizedBox(height: 10),
                                            Container(
                                              // margin:EdgeInsets.only(top: 6),
                                              width: index == 1
                                                  ? MediaQuery.of(context)
                                                          .size
                                                          .width -
                                                      24 -
                                                      80 -
                                                      10
                                                  : MediaQuery.of(context)
                                                          .size
                                                          .width -
                                                      24 -
                                                      25 -
                                                      10,
                                              height: 48,
                                              color: Colors.white,
                                              child: index == 0
                                                  ? TextField(
                                                      controller:
                                                          TextEditingController(
                                                              text: list[0] +
                                                                  "   " +
                                                                  userInfo.phone
                                                                      .toString()),
                                                      enabled: false,
                                                      onChanged:
                                                          (String text) => {
                                                        print(text),
                                                      },
                                                      obscureText: false,
                                                      decoration:
                                                          InputDecoration(
                                                        hintText: list[index],
                                                        border: OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5.0),
                                                            borderSide:
                                                                BorderSide
                                                                    .none),
                                                      ),
                                                    )
                                                  : Obx(() {
                                                      return TextField(
                                                        // controller: TextEditingController(text: index==0?list[0]:''),
                                                        // enabled: index==0?false:true,
                                                        onChanged:
                                                            (String text) => {
                                                          print(text),
                                                          // if (index == 0){
                                                          //   _retrievePswController.phoneString(text),
                                                          // }else
                                                          if (index == 1)
                                                            {
                                                              _retrievePswController
                                                                  .code(text),
                                                            }
                                                          else if (index == 2)
                                                            {
                                                              _retrievePswController
                                                                  .psw(text),
                                                            }
                                                          else if (index == 3)
                                                            {
                                                              _retrievePswController
                                                                  .psw2(text),
                                                            }
                                                        },
                                                        keyboardType: index <= 1
                                                            ? TextInputType
                                                                .phone
                                                            : TextInputType
                                                                .emailAddress,
                                                        obscureText: index == 1
                                                            ? codeShow.value
                                                            : !_retrievePswController
                                                                .passwordVisible
                                                                .value,
                                                        maxLength:
                                                            index == 1 ? 6 : 20,

                                                        // obscureText: index==0?false:_retrievePswController.passwordVisible.value,
                                                        decoration:
                                                            InputDecoration(
                                                          hintText: list[index],
                                                          counterText: "",
                                                          border: OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5.0),
                                                              borderSide:
                                                                  BorderSide
                                                                      .none),
                                                        ),
                                                      );
                                                    }),
                                            ),
                                            index == 0
                                                ? SizedBox()
                                                : index == 1
                                                    ? GestureDetector(
                                                        onTap: () {
                                                          if (_retrievePswController
                                                              .isCountDown) {
                                                            return;
                                                          }

                                                          FocusManager.instance
                                                              .primaryFocus!
                                                              .unfocus();
                                                          print("获取验证码");

                                                          ///https://DOMAIN/weclubbing/remote/personal/cert/captcha/client
                                                          /// DOMAIN = isDebug ? "test.vicpalm.com":"www.vicpalm.com"
                                                          // final _url =
                                                          //     '${Urls.apiUrl}/remote/auth/user/profile/reset/password/captcha/client';
                                                          String url;
                                                          if (kReleaseMode) {
                                                            //
                                                            //release
                                                            url =
                                                                "https://www.vicpalm.com/weclubbing/remote/auth/user/profile/reset/password/captcha/client";
                                                          } else {
                                                            //debug
                                                            url =
                                                                "https://test.vicpalm.com/weclubbing/remote/auth/user/profile/reset/password/captcha/client";
                                                          }
                                                          if (_retrievePswController
                                                                  .phoneString
                                                                  .value
                                                                  .length ==
                                                              0) {
                                                            DSToast.show(
                                                                text:
                                                                    "请输入手机号！");
                                                            return;
                                                          } else if (_retrievePswController
                                                                  .phoneString
                                                                  .value
                                                                  .length !=
                                                              11) {
                                                            DSToast.show(
                                                                text:
                                                                    "输入的手机号码错误！");
                                                            return;
                                                          }
                                                          _retrievePswController
                                                              .phoneCaptchaClientAction(
                                                                  key: _retrievePswController
                                                                      .rsaEncryptedSalt16!,
                                                                  url: _retrievePswController
                                                                      .salt16EncryptorEncrypt(
                                                                          url));
                                                        },
                                                        child: Container(
                                                          width: 80,
                                                          height: 28,
                                                          decoration:
                                                              BoxDecoration(
                                                            border:
                                                                new Border.all(
                                                              color: Color(
                                                                  0xff2F95FB), //边框颜色
                                                              width: 1, //边框宽度
                                                            ), // 边色与边宽度
                                                            color: Colors
                                                                .white, // 底色
                                                            // boxShadow: [
                                                            //   BoxShadow(
                                                            //     blurRadius: 2, //阴影范围
                                                            //     spreadRadius: 1, //阴影浓度
                                                            //     color: Colors.grey, //阴影颜色
                                                            //   ),
                                                            // ],
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        19), // 圆角也可控件一边圆角大小
                                                            //borderRadius: BorderRadius.only(
                                                            //  topRight: Radius.circular(10),
                                                            // bottomRight: Radius.circular(10)) //单独加某一边圆角
                                                          ),
                                                          alignment:
                                                              Alignment.center,
                                                          // color: Color(0xffffffff),
                                                          child: Obx(() {
                                                            return (!_retrievePswController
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
                                                                          width:
                                                                              20,
                                                                          alignment:
                                                                              Alignment.center,
                                                                          child:
                                                                              DSCountdown(
                                                                            duration:
                                                                                _retrievePswController.countDownDuration,
                                                                            textStyle: TextStyle(
                                                                                color: Color(0xff2F95FB),
                                                                                //设置字体颜色
                                                                                fontSize: CustomTheme.fontSize12,
                                                                                fontFamily: CustomTheme.fontFamily //设置字体大小ß
                                                                                ),
                                                                            onChange:
                                                                                (value) {},
                                                                            onFinished:
                                                                                _retrievePswController.finishCountDown,
                                                                          ),
                                                                        ),
                                                                        Text(
                                                                            "s后重试",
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
                                                        ),
                                                      )
                                                    : Container(
                                                        width: 25,
                                                        height: 25,
                                                        color: Colors.white,
                                                        child: InkWell(
                                                          onTap: () {
                                                            _retrievePswController
                                                                .passwordVisible(
                                                                    !_retrievePswController
                                                                        .passwordVisible
                                                                        .value);
                                                          },
                                                          child: Obx(() {
                                                            return Icon(
                                                              _retrievePswController
                                                                          .passwordVisible
                                                                          .value ==
                                                                      true
                                                                  ? Icons
                                                                      .visibility_outlined
                                                                  : Icons
                                                                      .visibility_off_outlined,
                                                              color:
                                                                  Colors.black,
                                                              size: 12.0,
                                                              semanticLabel:
                                                                  'Text to announce in accessibility modes',
                                                            );
                                                          }),
                                                        )),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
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

  void _getMoreData(int index) {}

  void tapAction(int index, BuildContext context) {
    print(index);
  }
}
