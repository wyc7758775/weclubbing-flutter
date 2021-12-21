import 'dart:io';

import 'package:com_weclubbing_vicpalm/routes/setting/bindings/apple_ac_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/apple_ac_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

/// 苹果认证
@GetXRouteGetPage(
  name: SettingPageKeys.settingAppleAuthentication,
  binding: AppleACBinding,
)
class SettingAppleAuthenticationPage extends StatelessWidget {
  /// 构造
  const SettingAppleAuthenticationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(titleText: '苹果认证'),
      body: Center(
        child: Column(
          children: [
            Image.asset(
              'assets/images/bbb.png',
              width: MediaQuery.of(context).size.width - 32,
              height: (MediaQuery.of(context).size.width - 32) * 158 / 343,
            ),
            const SizedBox(height: 24),
            const Text("未认证",
                style: TextStyle(
                  color: Color(0xff5FA4E9), //设置字体颜色
                  fontSize: 18, //设置字体大小
                )),
            const SizedBox(height: 15),
            // Container(width:160 ,height: 0.5,color:Color(0xffeeeeee) ),
            const SizedBox(height: 8),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [Image.asset('assets/images/ic_launcher_android.png',width: 13,height: 16),
            //     const Text("1863542168795",
            //         style: TextStyle(
            //           color: Color(0xff37424D), //设置字体颜色
            //           fontSize: 14, //设置字体大小
            //         ))],
            // ),
            const SizedBox(height: 8),
            // Container(width:160 ,height: 0.5,color:Color(0xffeeeeee) ),
            // const SizedBox(height: 70),
            Container(
              // margin: EdgeInsets.only(top: 50),
              width: MediaQuery.of(context).size.width - 32,
              height: 40,
              child: ElevatedButton(

                  // color: Colors.blue,

                  onPressed: () async {
                    // final credential = await SignInWithApple.getAppleIDCredential(
                    //   scopes: [
                    //     AppleIDAuthorizationScopes.email,
                    //     AppleIDAuthorizationScopes.fullName,
                    //   ],
                    // );
                    //
                    // if (credential != null) {
                    //   debugPrint("facebook userInfo : userId=${credential.userIdentifier}   email=${credential.email}  giveName=${credential.givenName}   familyName=${credential.familyName}");
                    // }
                  },
                  // => Navigator.pop(context, "我是返回值"),

                  child: Text("添加认证",
                      style:
                          const TextStyle(color: Colors.white, fontSize: 14.0)),
                  // shape: const RoundedRectangleBorder(
                  //     side: BorderSide.none,
                  //     borderRadius:
                  //     BorderRadius.all(Radius.circular(20))),
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(Colors.blue),
                    //背景颜色
                    foregroundColor: MaterialStateProperty.all(Colors.black),
                    //字体颜色
                    // overlayColor: MaterialStateProperty.all(
                    //     Color(0xffffffff)), // 高亮色
                    shadowColor: MaterialStateProperty.all(Color(0xffffffff)),
                    //阴影颜色
                    elevation: MaterialStateProperty.all(0),
                    //阴影值
                    textStyle:
                        MaterialStateProperty.all(TextStyle(fontSize: 12)),
                    //字体
                    side: MaterialStateProperty.all(
                        BorderSide(width: 1, color: Color(0xffCAD0DB))),
                    //边框
                    shape: MaterialStateProperty.all(const StadiumBorder(
                        side: BorderSide(
                      //设置 界面效果
                      style: BorderStyle.solid,
                      color: Color(0xffFF7F24),
                    ))), //圆角弧度
                  )),
            )
          ],
        ),
      ),
    );
  }

  void action() {
    if (Platform.isIOS) {}
  }
}
