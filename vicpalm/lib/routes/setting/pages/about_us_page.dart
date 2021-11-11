import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/apple_ac_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

@GetXRouteGetPage(name: SettingPageKeys.aboutUs)
class AbountUsPage extends StatelessWidget {
  // const AbountUsPage({Key? key}) : super(key: key);
  final loadOk = false.obs;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      appBar: const DSNavBar(
          title: Text("关于我们",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),

      body:  Center(
      child: Expanded(
      child:
      Stack(
        children: [WebView(
        initialUrl: "https://oss.vicpalm.com/static/weclubbing/protocol-zcrs/about_us.html",
        //JS执行模式 是否允许JS执行
        javascriptMode: JavascriptMode.unrestricted,
          onPageFinished: (url) {
            loadOk(true);
          },
    ),
          Obx(() {
            return loadOk.value==true?SizedBox():Container(
              color: Colors.white,
            );
          })]
      )))


      // Center(
      //   child: Column(
      //     children: [
      //       Expanded(
      //           child: Column(
      //         children: [
      //           const SizedBox(height: 50),
      //           Image.asset('assets/images/ic_launcher_ios.jpg',
      //               width: 111, height: 111),
      //           const SizedBox(height: 24),
      //           const Text("掌天下商机, 控千军万马",
      //               style: TextStyle(
      //                 color: Color(0xff37424D), //设置字体颜色
      //                 fontSize: 15, //设置字体大小
      //               )),
      //           const SizedBox(height: 15),
      //           const Text("让生活成为一\"键\"事",
      //               style: TextStyle(
      //                 color: Color(0xff37424D), //设置字体颜色
      //                 fontSize: 15, //设置字体大小
      //               )),
      //           const SizedBox(height: 40),
      //           Container(width: 160, height: 0.5, color: Color(0xffeeeeee)),
      //           const SizedBox(height: 8),
      //           Container(
      //             width: 220,
      //             child: Row(
      //               mainAxisAlignment: MainAxisAlignment.start,
      //               children: [
      //                 Image.asset('assets/images/ic_launcher_android.png',
      //                     width: 13, height: 16),
      //                 const SizedBox(width: 10),
      //                 // Container(
      //                 // width: 90,
      //                 // child:
      //                 const Text("客服电话",
      //                     style: TextStyle(
      //                       color: Color(0xff37424D), //设置字体颜色
      //                       fontSize: 14, //设置字体大小
      //                     )),
      //                 // ),
      //                 const SizedBox(width: 10),
      //                 const Text("400-003-2229",
      //                     style: TextStyle(
      //                       color: Color(0xff5FA4E9), //设置字体颜色
      //                       fontSize: 14, //设置字体大小
      //                     ))
      //               ],
      //             ),
      //           ),
      //           const SizedBox(height: 8),
      //           Container(width: 160, height: 0.5, color: Color(0xffeeeeee)),
      //           const SizedBox(height: 8),
      //           Container(
      //             width: 220,
      //             child: Row(
      //               mainAxisAlignment: MainAxisAlignment.start,
      //               children: [
      //                 Image.asset('assets/images/ic_launcher_android.png',
      //                     width: 13, height: 16),
      //                 const SizedBox(width: 10),
      //                 Container(
      //                   width: 90,
      //                   child: Text("微信公众号：",
      //                       style: TextStyle(
      //                         color: Color(0xff37424D), //设置字体颜色
      //                         fontSize: 14, //设置字体大小
      //                       )),
      //                 ),
      //                 const Text("vpalmtech",
      //                     style: TextStyle(
      //                       color: Color(0xff37424D), //设置字体颜色
      //                       fontSize: 14, //设置字体大小
      //                     )),
      //               ],
      //             ),
      //           ),
      //           const SizedBox(height: 8),
      //           Container(width: 160, height: 0.5, color: Color(0xffeeeeee)),
      //           const SizedBox(height: 15),
      //           const Text("版本号：2.0.20",
      //               style: TextStyle(
      //                 color: Color(0xff37424D), //设置字体颜色
      //                 fontSize: 12, //设置字体大小
      //               )),
      //         ],
      //       )),
      //       const Text(
      //         "Copyright © 2018.广西掌胜科技集团有限公司. All rights reserved.",
      //         style: TextStyle(
      //           color: Color(0xff9A9A9A), //设置字体颜色
      //           fontSize: 11,
      //           //设置字体大小
      //         ),
      //         maxLines: 2,
      //         textAlign: TextAlign.center,
      //       ),
      //       const SizedBox(height: 30),
      //     ],
      //   ),
      // ),
    );
  }
}
