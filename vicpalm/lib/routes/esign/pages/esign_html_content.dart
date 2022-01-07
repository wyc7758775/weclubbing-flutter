import 'dart:io';

import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';

///第三方签约页面
@GetXRouteGetPage(name: EsignPageKeys.htmlContent)
class EsignHtmlContent extends StatefulWidget {
  /// 构造函数
  const EsignHtmlContent({Key? key}) : super(key: key);

  @override
  State<EsignHtmlContent> createState() => _EsignHtmlContentState();
}

class _EsignHtmlContentState extends State<EsignHtmlContent> {
  /// 协议数据
  late final String signUrl;

  late WebViewController controller;

  ///
  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid) WebView.platform = AndroidWebView();
    final dynamic signUrlParams = Get.arguments['signUrl'];
    signUrl = signUrlParams as String;
  }

  ///
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(titleText: 'e签宝签署'),
      body: WebView(
        // 'https://smlt.esign.cn/41wf5T78ZCnz'
        initialUrl: signUrl,
        javascriptMode: JavascriptMode.unrestricted,
        onWebViewCreated: _onWebViewCreated,
        navigationDelegate: (NavigationRequest request) {
          // NavigationRequest(url: alipays://platformapi/startapp?appId=2019042964339413&query=page%3Dsign%26flowId%3D0a83e794332843ccab0d736235f472de%26signerId%3D621f98b3c67b46ff9e1dbb5386f61e75%26env%3Dsml&page=pages%2Fstartup%2Findex, isForMainFrame: true)
          print(request.toString());
          final _url = request.url;
          if (_url.startsWith('http://') || _url.startsWith('https://')) {
            return NavigationDecision.navigate;
          }
          return NavigationDecision.prevent;
        },
        javascriptChannels: <JavascriptChannel>{
          JavascriptChannel(
            name: 'Print',
            onMessageReceived: (JavascriptMessage message) {
              print(message.message);
            },
          ),
        },
      ),
    );
  }

  void _onWebViewCreated(WebViewController c) {
    controller = c;
    // controller.
  }
}
