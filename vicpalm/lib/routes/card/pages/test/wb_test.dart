import 'package:com_weclubbing_vicpalm/routes/card/pages/test/test.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/scan/page/qr_code_page.dart';
import 'package:flutter/material.dart';

/// 测试页
class WbTest extends StatefulWidget {
  /// 测试页
  const WbTest({Key? key}) : super(key: key);

  @override
  _WbTestState createState() => _WbTestState();
}

class _WbTestState extends State<WbTest> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "组件测试页",
      body: SimplePlayback(),
    );
  }
}
