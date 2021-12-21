import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/settle_in_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

@GetXRouteGetPage(
    name: SettlePageKeys.settleInWebView, middlewares: [MustSignIn])

/// 企业介绍
class SettleInWebView extends StatefulWidget {
  ///
  const SettleInWebView({Key? key}) : super(key: key);

  @override
  _SettleInWebView createState() => _SettleInWebView();
}

/// 入驻信息填写引导
class _SettleInWebView extends State<SettleInWebView> {
  final url = "".obs;
  final title = "内容详情".obs;

  ///初始化
  @override
  void initState() {
    super.initState();

    ///赋值
    if (Get.parameters["url"] != null) {
      url(Get.parameters["url"] as String);
    }
    if (Get.parameters["title"] != null) {
      title(Get.parameters["title"] as String);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: title.value,
      body: Stack(children: [
        Column(children: [
          Expanded(
            child: WebView(
              initialUrl: url.value,
              //JS执行模式 是否允许JS执行
              javascriptMode: JavascriptMode.unrestricted,
            ),
          ),
        ]),
      ]),
    );
  }
}
