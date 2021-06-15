import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetCellExample,
)
class CellExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: const DSNavBar(titleText: 'Cell 单元格'),
      body: SingleChildScrollView(
        child: Column(
          children: renderExample(),
        ),
      ),
    );
  }

  ///
  List<Widget> renderExample() {
    return [
      const DSCellGroup(
        title: '基础用法',
        children: [
          DSCell(
            title: '单元格',
            value: '内容',
          ),
          DSCell(
            border: false,
            title: '单元格',
            value: '内容',
            label: '描述信息',
          ),
        ],
      ),
      const DSCellGroup(
        title: '展示图标',
        children: [
          DSCell(
            leftIcon: Icons.ac_unit,
            title: '单元格',
            value: '内容',
            label: '描述信息',
          ),
          DSCell(
            leftIcon: DSIcons.locationO,
            title: '单元格',
            value: '内容',
            label: '描述信息',
          ),
          DSCell(
            border: false,
            leftIcon: DSIcons.locationO,
            title: '单元格',
            value: '内容',
            label: '描述信息',
            rightIcon: DSIcons.locationO,
          ),
        ],
      ),
      const DSCellGroup(
        title: '只设置内容',
        children: [
          DSCell(
            border: false,
            value: '内容',
          ),
        ],
      ),
      DSCellGroup(
        title: '展示箭头',
        children: [
          DSCell(
            title: '单元格',
            arrowDirection: CellArrowDirection.right,
            onPress: handlePress,
          ),
          DSCell(
            title: '单元格',
            value: '内容',
            arrowDirection: CellArrowDirection.right,
            onPress: handlePress,
          ),
          DSCell(
            border: false,
            title: '单元格',
            value: '内容',
            arrowDirection: CellArrowDirection.down,
            onPress: handlePress,
          ),
        ],
      ),
      const DSCellGroup(
        title: '垂直居中',
        children: [
          DSCell(
            border: false,
            title: '单元格',
            value: '内容',
            label: '描述信息',
            center: true,
          ),
        ],
      ),
      const DSCellGroup(
        title: '大单元格',
        children: [
          DSCell(
            border: false,
            size: CellSize.large,
            title: '单元格',
            value: '内容',
            label: '描述信息',
          ),
        ],
      ),
      const DSCellGroup(
        title: '自定义左侧组件',
        children: <Widget>[
          DSCell(
            border: false,
            titleWidget: DSText(data: '自定义左边组件'),
            value: '内容',
          )
        ],
      )
    ];
  }

  ///
  void handlePress() {}
}
