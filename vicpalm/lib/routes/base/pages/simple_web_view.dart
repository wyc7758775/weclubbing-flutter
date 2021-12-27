import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';

/// 简单浏览器属性
class SimpleWebViewProps {
  /// 构造
  const SimpleWebViewProps({
    this.title,
    this.url,
  });

  ///
  final String? title;

  ///
  final String? url;
}

/// 简单浏览器
@GetXRouteGetPage(name: BasePageKeys.simpleWebView)
class SimpleWebView extends StatefulWidget {
  ///
  const SimpleWebView({
    Key? key,
    this.props,
  }) : super(key: key);

  /// 参数
  final SimpleWebViewProps? props;

  /// 创建状态
  @override
  _SimpleWebViewState createState() => _SimpleWebViewState();
}

class _SimpleWebViewState extends State<SimpleWebView> {
  late WebViewController _controller;

  @override
  Widget build(BuildContext context) {
    final _arguments = Get.arguments as SimpleWebViewProps?;
    final _props = widget.props ?? _arguments;

    PreferredSizeWidget? _appBar;
    if (_props != null && _props.title != null) {
      _appBar = DSNavBar(titleText: _props.title);
    }

    Widget _body = const SizedBox.shrink();
    if (_props != null && _props.url != null) {
      _body = WebView(
        initialUrl: _props.url,
        javascriptMode: JavascriptMode.unrestricted,
        onPageFinished: (_) async {
          await _controller.runJavascript(
            "var meta = document.createElement('meta'); meta.setAttribute('name', 'viewport'); meta.setAttribute('content', 'width=device-width, initial-scale=1, user-scalable=no, viewport-fit=cover'); document.getElementsByTagName('head')[0].appendChild(meta);",
          );
          await Future<void>.delayed(const Duration(milliseconds: 100));
          _controller.scrollTo(0, 0);
        },
        onWebViewCreated: (controller) {
          _controller = controller;
        },
      );
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: _appBar,
      body: _body,
    );
  }
}
