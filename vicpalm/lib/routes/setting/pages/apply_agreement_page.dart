import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

@GetXRouteGetPage(name: SettingPageKeys.applyAgreement)
class APPlyAgreementPage extends StatelessWidget {
  Map<String, dynamic> dic = Get.parameters;
  final loadOk = false.obs;

  @override
  Widget build(BuildContext context) {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 2), () {
      print("2秒后执行");
      _toastCancel();
    });
    return Scaffold(
      backgroundColor: const Color(0xffF8F8F8),
      appBar: DSNavBar(
          title: Text(
              dic != null &&
                      dic["title"] != null &&
                      (dic["title"] as String) == "隐私政策"
                  ? "隐私政策"
                  : dic != null &&
                          dic["title"] != null &&
                          (dic["title"] as String) == "预充值说明"
                      ? "预充值说明"
                      : "使用协议",
              style: const TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      body: Center(
        child: Expanded(
          child: Container(
            color: Colors.white,
            child: Stack(
              children: [
                WebView(
                  initialUrl: dic != null &&
                          dic["title"] != null &&
                          (dic["title"] as String) == "隐私政策"
                      ? "https://oss.vicpalm.com/static/weclubbing/protocol-zcrs/privacyPolicy.html"
                      : dic != null &&
                              dic["title"] != null &&
                              (dic["title"] as String) == "预充值说明"
                          ? "https://oss.vicpalm.com/static/weclubbing/protocol-zcrs/RechargeRule.html"
                          : "https://oss.vicpalm.com/static/weclubbing/protocol-zcrs/user_agreement.html?id=allShow",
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
                })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
