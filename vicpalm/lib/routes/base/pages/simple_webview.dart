import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';

/// 简单浏览器属性
class SimpleWebviewProps {
  /// 构造
  const SimpleWebviewProps({
    this.title,
    this.url,
  });

  ///
  final String? title;

  ///
  final String? url;
}

/// 简单浏览器
@GetXRouteGetPage(name: BasePageKeys.simpleWebview)
class SimpleWebview extends StatefulWidget {
  ///
  const SimpleWebview({Key? key}) : super(key: key);

  /// 创建状态
  @override
  _SimpleWebviewState createState() => _SimpleWebviewState();
}

class _SimpleWebviewState extends State<SimpleWebview> {
  @override
  Widget build(BuildContext context) {
    final _props = Get.arguments as SimpleWebviewProps;
    if (_props.url == null) {
      return const SizedBox.shrink();
    }
    return Scaffold(
      appBar: DSNavBar(titleText: _props.title),
      body: WebView(initialUrl: _props.url),
    );
  }
}
