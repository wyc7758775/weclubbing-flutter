import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

///
@GetXRouteGetPage(name: SettingPageKeys.versionDsc)
class VersionDscPage extends StatelessWidget {
  ///
  const VersionDscPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      appBar: const DSNavBar(
          title: Text("版本说明",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      body: Center(
        child: Column(
          children: [
            Expanded(
                child: Column(
              children: [
                const SizedBox(height: 50),
                Image.asset('assets/images/ic_launcher_ios.jpg',
                    width: 111, height: 111),
                const SizedBox(height: 24),
                const Text("掌创人生",
                    style: TextStyle(
                        color: Color(0xff27B3E9), //设置字体颜色
                        fontSize: 30,
                        fontWeight: CustomTheme.fontWeightLgBold //设置字体大小

                        )),
                const SizedBox(height: 40),
                Container(
                    width: 160, height: 0.5, color: const Color(0xffeeeeee)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/ic_launcher_android.png',
                        width: 13, height: 16),
                    const SizedBox(width: 10),
                    // Container(
                    // width: 90,
                    // child:
                    const Text("软件版本：2.0.20",
                        style: TextStyle(
                          color: Color(0xff37424D), //设置字体颜色
                          fontSize: 14, //设置字体大小
                        )),
                    // ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                    width: 160, height: 0.5, color: const Color(0xffeeeeee)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/ic_launcher_android.png',
                        width: 13, height: 16),
                    const SizedBox(width: 10),
                    const Text("手机系统版本：27",
                        style: TextStyle(
                          color: Color(0xff37424D), //设置字体颜色
                          fontSize: 14, //设置字体大小
                        )),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                    width: 160, height: 0.5, color: const Color(0xffeeeeee)),
                const SizedBox(height: 15),
                const Text("当前已是最新版本",
                    style: TextStyle(
                      color: Color(0xffCDCDCD), //设置字体颜色
                      fontSize: 12, //设置字体大小
                    )),
              ],
            )),
          ],
        ),
      ),
    );
  }
}
