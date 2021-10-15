import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/wechat_ac_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/wechat_ac_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

///
@GetXRouteGetPage(name: SettingPageKeys.wechatAc, binding: WechatACBinding)
class WechatACPage extends StatelessWidget {
  ///
  const WechatACPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("微信认证",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      body: Center(
        child: Column(
          children: [
            Image.asset(
              'assets/images/bbb.png',
              width: MediaQuery.of(context).size.width - 32,
              height: (MediaQuery.of(context).size.width - 32) * 158 / 343,
            ),
            const SizedBox(height: 24),
            const Text("已认证微信",
                style: TextStyle(
                  color: Color(0xff5FA4E9), //设置字体颜色
                  fontSize: 18, //设置字体大小
                )),
            const SizedBox(height: 15),
            Container(width: 160, height: 0.5, color: const Color(0xffeeeeee)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/ic_launcher_android.png',
                    width: 13, height: 16),
                const Text("1863542168795",
                    style: TextStyle(
                      color: Color(0xff37424D), //设置字体颜色
                      fontSize: 14, //设置字体大小
                    ))
              ],
            ),
            const SizedBox(height: 8),
            Container(width: 160, height: 0.5, color: const Color(0xffeeeeee)),
            const SizedBox(height: 70),
            Container(
              // margin: EdgeInsets.only(top: 50),
              width: MediaQuery.of(context).size.width - 32,
              height: 40,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context, "我是返回值"),
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(Colors.blue),
                  //背景颜色
                  foregroundColor: MaterialStateProperty.all(Colors.black),
                  //字体颜色
                  // overlayColor: MaterialStateProperty.all(
                  //     Color(0xffffffff)), // 高亮色
                  shadowColor:
                      MaterialStateProperty.all(const Color(0xffffffff)),
                  //阴影颜色
                  elevation: MaterialStateProperty.all(0),
                  //阴影值
                  textStyle:
                      MaterialStateProperty.all(const TextStyle(fontSize: 12)),
                  //字体
                  side: MaterialStateProperty.all(
                      const BorderSide(width: 1, color: Color(0xffCAD0DB))),
                  //边框
                  shape: MaterialStateProperty.all(const StadiumBorder(
                      side: BorderSide(
                    style: BorderStyle.solid, //设置 界面效果
                    color: Color(0xffFF7F24),
                  ))), //圆角弧度
                ),
                child: const Text("解除认证",
                    style: TextStyle(color: Colors.white, fontSize: 14.0)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
