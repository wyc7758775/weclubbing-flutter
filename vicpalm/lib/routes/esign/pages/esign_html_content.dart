import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:webview_flutter/webview_flutter.dart';

export 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';

@GetXRouteGetPage(name: EsignPageKeys.htmlContent)
///第三方签约页面
class EsignHtmlContent extends StatelessWidget {
  /// 协议数据
  late String signUrl;

  ///
  EsignHtmlContent({Key? key}) : super(key: key) {
    final dynamic signUrlParams = Get.arguments['signUrl'];
    signUrl = signUrlParams as String;
  }

  ///
  void initState() {}

  ///
  void dispose() {
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "e签宝签署",
      body: Stack(children: [
        Column(children: [
          Expanded(
            child: WebView(
              initialUrl: signUrl,
              //JS执行模式 是否允许JS执行
              javascriptMode: JavascriptMode.unrestricted,
            ),
          ),
        ]),
      ]),
    );
  }
}
