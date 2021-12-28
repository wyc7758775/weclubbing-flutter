import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetTextExample,
)
class TextExample extends StatefulWidget {
  @override
  _TextExampleState createState() => _TextExampleState();
}

///
class _TextExampleState extends State<TextExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DSNavBar(titleText: 'Text 文本'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _renderText('t28 文本 极粗体', context.t28.black),
            _renderText('t28 文本 粗体', context.t28.bold),
            _renderText('t28 文本 中粗体', context.t28.medium),
            _renderText('t28 文本 常规体', context.t28.normal),
            _renderText('t28 文本 细体', context.t28.light),
            _renderText('t28 文本 极细体', context.t28.thin),
            const SizedBox(height: 36),
            _renderText('t28 文本', context.t28),
            _renderText('t26 文本', context.t26),
            _renderText('t24 文本', context.t24),
            _renderText('t22 文本', context.t22),
            _renderText('t18 文本', context.t18),
            _renderText('t17 文本', context.t17),
            _renderText('t16 文本', context.t16),
            _renderText('t15 文本', context.t15),
            _renderText('t14 文本', context.t14),
            _renderText('t13 文本', context.t13),
            _renderText('t12 文本', context.t12),
            _renderText('t11 文本', context.t11),
          ],
        ),
      ),
    );
  }

  Widget _renderText(String text, TextStyle style) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Text(
          '${text} fs(${style.fontSize})',
          style: style,
        ),
      ),
    );
  }
}
