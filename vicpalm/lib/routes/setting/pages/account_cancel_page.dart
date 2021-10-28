import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/apple_ac_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

@GetXRouteGetPage(name: SettingPageKeys.accountCancel)
class AccountCancelPage extends StatelessWidget {
  const AccountCancelPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      appBar: const DSNavBar(
          title: Text("账户注销",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      // AppBar(
      //   title: const Text("手机认证",
      //       style: TextStyle(
      //         color: Colors.black, //设置字体颜色
      //         fontSize: 20, //设置字体大小
      //       )),
      //   leading: IconButton(
      //     icon: const Icon(
      //       Icons.arrow_back_ios,
      //       color: Colors.black,
      //     ),
      //     onPressed: () => Navigator.pop(context, "我是返回值"),
      //   ),
      //   backgroundColor: Colors.white,
      //   centerTitle: true,
      // ),

      body: Center(
        child: Column(
          children: [
            Expanded(
                child: Column(
              children: [
                Image.asset(
                  'assets/images/bbb.png',
                  width: MediaQuery.of(context).size.width - 32,
                  height: (MediaQuery.of(context).size.width - 32) * 158 / 343,
                ),
                const SizedBox(height: 24),
                const Text("注销规则",
                    style: TextStyle(
                        color: Color(0xff525558), //设置字体颜色
                        fontSize: 18,
                        fontWeight: CustomTheme.fontWeightBold //设置字体大小
                        )),
                const SizedBox(height: 15),
                Container(
                  width: MediaQuery.of(context).size.width - 48 * 2,
                  child: const Text(
                      "1.注销后您将无法登陆、使用账号。 \n2.注销后该账号的个人资料和历史信息（包括但不限于用户名、头像、需求、订单记录、绑定信息等）都将无法找回。 \n3.注销后您该账号已绑定的手机号、微信、微博等账号关联将无法登陆至掌尚约平台，所有关联信息将被清除。",
                      style: TextStyle(
                        color: Color(0xff525558), //设置字体颜色
                        fontSize: 12, //设置字体大小
                      )),
                ),
              ],
            )),
            Container(
              // margin: EdgeInsets.only(top: 50),
              width: MediaQuery.of(context).size.width - 32,
              height: 40,
              child: ElevatedButton(
                  // color: Colors.blue,
                  onPressed: (){

    Get.toNamed<dynamic>(SettingPageKeys.accountDelete);

    },
                  child: Text("申请注销",
                      style:
                          const TextStyle(color: Colors.white, fontSize: 16.0)),
                  // shape: const RoundedRectangleBorder(
                  //     side: BorderSide.none,
                  //     borderRadius:
                  //     BorderRadius.all(Radius.circular(20))),
                  style: ButtonStyle(
                    backgroundColor:
                        MaterialStateProperty.all(Colors.blue), //背景颜色
                    foregroundColor:
                        MaterialStateProperty.all(Colors.black), //字体颜色
                    // overlayColor: MaterialStateProperty.all(
                    //     Color(0xffffffff)), // 高亮色
                    shadowColor:
                        MaterialStateProperty.all(Color(0xffffffff)), //阴影颜色
                    elevation: MaterialStateProperty.all(0), //阴影值
                    textStyle:
                        MaterialStateProperty.all(TextStyle(fontSize: 12)), //字体
                    side: MaterialStateProperty.all(
                        BorderSide(width: 1, color: Color(0xffCAD0DB))), //边框
                    shape: MaterialStateProperty.all(const StadiumBorder(
                        side: BorderSide(
                      //设置 界面效果
                      style: BorderStyle.solid,
                      color: Color(0xffFF7F24),
                    ))), //圆角弧度
                  )),
            ),
            const SizedBox(height: 12),
            const Text("注销不可逆，请谨慎操作",
                style: TextStyle(
                  color: Color(0xff9A9A9A), //设置字体颜色
                  fontSize: 11,
                )),
            const SizedBox(height: 55),
          ],
        ),
      ),
    );
  }
}
