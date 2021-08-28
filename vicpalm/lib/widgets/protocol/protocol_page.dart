import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/widgets/protocol/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// create by 韦斌 on 2021/8/25 11:36
/// 说明: 相关协议html说明
@GetXRouteGetPage(
  name: ProtocolPageKeys.protocolPage,
)
class ProtocolPage extends StatelessWidget {
  /// 构造函数
  ProtocolPage({Key? key}) : super(key: key);

  /// 路由参数
  final info = Get.arguments as Map;

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: info["title"] != null ? info["title"].toString() : "标题",
      leadingColor: Colors.black,
      appBarColor: DSColors.white,
      backgroundColor: DSColors.white,
      titleStyle: TextStyle(
        color: DSColors.black,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      body: Container(
        color: Colors.white,
        child: WebView(
          initialUrl: info["url"] != null
              ? info["url"].toString()
              : "https://www.baidu.com",
          javascriptMode: JavascriptMode.unrestricted,
        ),
      ),
    );
  }
}
