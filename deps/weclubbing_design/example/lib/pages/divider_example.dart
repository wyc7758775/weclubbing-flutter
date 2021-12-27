import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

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
      const DSCellGroup(title: '基础用法（实线）', border: false),
      const DSDivider(),
      const DSCellGroup(title: '基础用法（虚线）', border: false),
      const DSDivider(dashed: true),

      ///
      const DSCellGroup(title: '纵向', border: false),
      SizedBox(
        height: 100,
        child: Row(
          children: const [
            SizedBox(width: 20, height: 20),
            DSDivider(direction: DSDividerDirection.vertical),
            SizedBox(width: 20, height: 20),
            DSDivider(direction: DSDividerDirection.vertical, dashed: true),
            SizedBox(width: 20, height: 20),
            DSDivider(
                text: '文本',
                direction: DSDividerDirection.vertical,
                dashed: true),
            SizedBox(width: 20, height: 20),
            DSDivider(
                text: '文本',
                direction: DSDividerDirection.vertical,
                contentPosition: DSDividerContentPosition.left),
            SizedBox(width: 20, height: 20),
            DSDivider(
                text: '文本',
                direction: DSDividerDirection.vertical,
                contentPosition: DSDividerContentPosition.right),
          ],
        ),
      ),

      ///
      const DSCellGroup(title: '1px', border: false),
      DSDividerTheme.merge(
        data: DSDividerTheme.of(context).copyWith(
          borderWidth: 1,
        ),
        child: const DSDivider(),
      ),

      ///
      const DSCellGroup(title: '展示文本', border: false),
      const DSDivider(text: '文本'),

      ///
      const DSCellGroup(title: '内容位置', border: false),
      const DSDivider(
          text: '文本', contentPosition: DSDividerContentPosition.left),
      const DSDivider(
          text: '文本', contentPosition: DSDividerContentPosition.right),

      ///
      const DSCellGroup(title: '虚线', border: false),
      const DSDivider(text: '虚线', dashed: true),

      ///
      const DSCellGroup(title: '自定义样式', border: false),
      DSDividerTheme(
        data: DSDividerTheme.of(context).copyWith(
          borderColor: Colors.blue,
          borderWidth: 1,
        ),
        child: const DSDivider(text: '文本'),
      ),
      DSDividerTheme.merge(
        data: DSDividerTheme.of(context).copyWith(
          borderColor: Colors.blue,
          borderWidth: 1,
        ),
        child: const DSDivider(text: '文本', dashed: true),
      ),
    ];
  }
}
