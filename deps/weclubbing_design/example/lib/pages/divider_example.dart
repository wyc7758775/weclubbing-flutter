import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetDividerExample,
)
class DividerExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DSNavBar(titleText: 'DSDivider 分割线'),
      body: SingleChildScrollView(
        child: Column(children: renderExample(context)),
      ),
    );
  }

  ///
  List<Widget> renderExample(BuildContext context) {
    return [
      const DSCellGroup(title: '基础用法'),
      const DSDivider(),

      ///
      const DSCellGroup(title: '1px'),
      const DSDivider(hairline: false),

      ///
      const DSCellGroup(title: '展示文本'),
      const DSDivider(text: '文本'),

      ///
      const DSCellGroup(title: '内容位置'),
      const DSDivider(
          text: '文本', contentPosition: DSDividerContentPosition.left),
      const DSDivider(
          text: '文本', contentPosition: DSDividerContentPosition.right),

      ///
      const DSCellGroup(title: '虚线'),
      const DSDivider(text: '虚线', dashed: true),

      ///
      const DSCellGroup(title: '自定义样式'),
      DSDividerTheme(
        data: DSDividerTheme.of(context).copyWith(
          borderColor: Colors.blue,
        ),
        child: const DSDivider(text: '文本', hairline: false),
      ),
      DSDividerTheme(
        data: DSDividerTheme.of(context).copyWith(
          borderColor: Colors.blue,
        ),
        child: const DSDivider(text: '文本', hairline: false, dashed: true),
      ),
    ];
  }
}
