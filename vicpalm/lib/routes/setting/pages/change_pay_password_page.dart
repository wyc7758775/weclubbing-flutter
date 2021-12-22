import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/pay_psw_setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/pay_psw_setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/pay_psw_setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

//
@GetXRouteGetPage(
    name: SettingPageKeys.settingChangePayPassword,
    binding: PayPswChangePageBinding)
class SettingChangePayPasswordPage extends GetView<dynamic> {
  // const PayPswSettingPage({Key? key}) : super(key: key);
  final _payPswSettingController = Get.find<PayPswSettingController>();
  final pswOldStr = "".obs;
  final pswStr = "".obs;
  final psw2Str = "".obs;
  final pswLength = 0.obs;

  @override
  Widget build(BuildContext context) {
    // DSDialog.show(
    //   titleText: "dfwq",
    // );
    _payPswSettingController.personHasPinAction(block: (dynamic v) {});
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DSNavBar(
          title: Text("设置/重置支付密码",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      body: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus!.unfocus();
        },
        child: Column(

            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 88),
              Obx(() {
                return Text(
                    _payPswSettingController.hasPin.value == false
                        ? (pswStr.value.length != 6 ? "设置支付密码" : "确认支付密码")
                        : (pswOldStr.value.length != 6 ||
                                (pswOldStr.value.length == 6 &&
                                    _payPswSettingController.hasPinTrue.value ==
                                        false)
                            ? "验证支付密码"
                            : pswStr.value.length != 6
                                ? "设置新支付密码"
                                : "再次输入新密码"),
                    style: const TextStyle(
                        color: Color(0xff37424D), fontSize: 20.0),
                    maxLines: 1,
                    textAlign: TextAlign.center);
              }),
              SizedBox(height: 12),
              Obx(() {
                return Text(
                    _payPswSettingController.hasPin.value == false
                        ? "请输入6位数字密码"
                        : pswOldStr.value.length != 6 ||
                                (pswOldStr.value.length == 6 &&
                                    _payPswSettingController.hasPinTrue.value ==
                                        false)
                            ? "请输入当前支付密码验证身份"
                            : "请输入6位数字密码",
                    style: const TextStyle(
                        color: Color(0xffA0A0A0), fontSize: 14.0),
                    maxLines: 1,
                    textAlign: TextAlign.center);
              }),
              SizedBox(height: 24),
              Container(
                // margin: EdgeInsets.only(left: 40),
                color: Colors.red,
                width: MediaQuery.of(context).size.width,
                child: Obx(() {
                  return Stack(children: [
                    // Positioned(
                    //   left:0,
                    //   right:0,
                    //   top: 0,
                    //   bottom: 0,
                    //   child:
                    Container(
                      color: Colors.orange,
                      child: DSField.password(
                        maxLength: 6,
                        value: "",
                        visible: false,
                        change: (text) {
                          //
                        },
                      ),
                    ),

                    // ),

                    (_payPswSettingController.hasPin.value == true &&
                                pswOldStr.value.length != 6) ||
                            (_payPswSettingController.hasPinTrue.value ==
                                    false &&
                                _payPswSettingController.hasPin.value == true &&
                                pswOldStr.value.length == 6)
                        ? Container(
                            color: Colors.yellow,
                            child: (DSField.password(
                              maxLength: 6,
                              value: pswOldStr.value,
                              visible: false,
                              change: (text) {
                                print(text);
                                pswOldStr(text);
                                print("1旧密码" + text);
                                pswOldStr.value.length == 6
                                    ? _payPswSettingController
                                        .personPinRightAction(
                                            pin: pswOldStr.value,
                                            block: (dynamic v) {
                                              _payPswSettingController
                                                          .hasPinTrue.value ==
                                                      false
                                                  ? pswOldStr("")
                                                  : print("object");
                                            })
                                    : print("object");
                                //
                              },
                            )),
                          )
                        : (SizedBox()),
                    pswOldStr.value.length == 6 &&
                            pswStr.value.length != 6 &&
                            _payPswSettingController.hasPinTrue.value == true
                        ? Container(
                            color: Colors.blue,
                            child: (DSField.password(
                              maxLength: 6,
                              value: pswStr.value,
                              visible: false,
                              change: (text) {
                                print(text);
                                pswStr(text);
                                print("1密码" + text);
                              },
                            )),
                          )
                        : (SizedBox()),

                    (_payPswSettingController.hasPin.value == true &&
                                pswOldStr.value.length == 6 &&
                                pswStr.value.length == 6) ||
                            pswStr.value.length == 6
                        ? Container(
                            color: Colors.pink,
                            child: DSField.password(
                              maxLength: 6,
                              value: psw2Str.value,
                              visible: false,
                              change: (text) {
                                print(text);
                                psw2Str(text);
                                print("1确认密码" + text);

                                ///
                                ///
                                ///
                                if (psw2Str.value.length == 6) {
                                  if (pswStr.value != psw2Str.value) {
                                    DSToast.show(text: "新密码不一致");
                                    return;
                                  }
                                  _payPswSettingController
                                      .reSetPayPswWithOldPswAction(
                                          oldPin: pswOldStr.value,
                                          newPin: pswStr.value,
                                          block: (dynamic v) {});
                                }
                                ;

                                ///
                              },
                            ),
                          )
                        : SizedBox()

                    // (pswStr.value.length != 6?DSField.password(
                    //   maxLength: 6,
                    //   value: pswStr.value,
                    //   visible: false,
                    //   change: (text){
                    //     print(text);
                    //
                    //     pswStr(text);
                    //     print("2密码"+text);
                    //   },
                    // ):DSField.password(
                    //   maxLength: 6,
                    //   value: psw2Str.value,
                    //   visible: false,
                    //   change: (text){
                    //     print(text);
                    //
                    //     psw2Str(text);
                    //     print("2确认密码"+text);
                    //   },
                    // ))
                    // Obx((){return
                    //   DSField.password(
                    //     maxLength: 6,
                    //     value: "",
                    //     visible: false,
                    //     change: (text){
                    //       print(text);
                    //       pswStr(text);
                    //       if (_payPswSettingController.hasPin.value==true){
                    //         if (pswOldStr.value.length != 6) {
                    //           pswOldStr(text);
                    //         }else if (pswStr.value.length != 6) {
                    //           pswStr(text);
                    //         }else if (psw2Str.value.length != 6) {
                    //           psw2Str(text);
                    //         }
                    //       }else{
                    //         if (pswStr.value.length != 6) {
                    //           pswStr(text);
                    //         }else if (psw2Str.value.length != 6) {
                    //           psw2Str(text);
                    //         }
                    //       }
                    //       pswLength(text.length);
                    //     },
                    //   )

                    ,
                  ]);
                }),
              ),
              Obx(() {
                return _payPswSettingController.hasPin.value == true
                    ? ElevatedButton(
                        // color: Colors.blue,
                        onPressed: () {
                          Get.toNamed<dynamic>(
                              SettingPageKeys.settingResetPayPassword);
                        },
                        // () =>
                        // Navigator.pop(context, "我是返回值"),
                        child: Text("忘记密码",
                            style: const TextStyle(
                                color: Color(0xffA0A0A0), fontSize: 12.0),
                            maxLines: 1,
                            textAlign: TextAlign.left),
                        style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.all(Colors.white),
                          //背景颜色
                          foregroundColor:
                              MaterialStateProperty.all(Color(0xff2F95FB)),
                          //字体颜色

                          elevation: MaterialStateProperty.all(0),
                          //阴影值
                          textStyle:
                              MaterialStateProperty.all(TextStyle(fontSize: 8)),
                          //字体
                          side: MaterialStateProperty.all(
                              BorderSide(width: 1, color: Colors.white)),
                          //边框
                          shape: MaterialStateProperty.all(const StadiumBorder(
                              side: BorderSide(
                            //设置 界面效果
                            style: BorderStyle.solid,
                            color: Color(0xff2F95FB),
                          ))), //圆角弧度
                        ))
                    : SizedBox();
              })
            ]),
      ),
    );
  }

  void tapAction(int index, BuildContext context) {
    print(index);
  }
}
