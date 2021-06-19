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
            title: '单元格',
            value: '内容',
            label: '描述信息',
          ),
          DSCell(
            border: false,
            title: '单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格',
            value: '内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容',
            label: '描述信息描述信息描述信息描述信息描述信息描述信息描述信息描述信息描述信息',
          ),
        ],
      ),
      const DSCellGroup(
        title: '小单元格',
        children: [
          DSCell(
            small: true,
            border: false,
            title: '单元格',
            value: '内容',
            label: '描述信息',
          ),
        ],
      ),
      const DSCellGroup(
        title: '多行',
        children: [
          DSCell(
            multiLine: true,
            title: '单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格',
            value: '内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容',
            label: '描述信息描述信息描述信息描述信息描述信息描述信息描述信息描述信息描述信息',
          ),
          DSCell(
            border: false,
            multiLine: true,
            maxLines: 3,
            title: '单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格',
            value: '内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容',
            label: '描述信息描述信息描述信息描述信息描述信息描述信息描述信息描述信息描述信息',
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
            leftIcon: DSIcons.locationO,
            title: '单元格',
            value: '内容',
            label: '描述信息',
            rightIcon: DSIcons.locationO,
          ),
          DSCell(
            border: false,
            leftIcon: DSIcons.locationO,
            title: '单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格',
            value: '内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容',
            label: '描述信息描述信息描述信息描述信息描述信息描述信息描述信息描述信息描述信息',
            rightIcon: DSIcons.locationO,
          ),
        ],
      ),
      const DSCellGroup(
        title: '只设置内容',
        children: [
          DSCell(
            leftIcon: DSIcons.locationO,
            value: '内容',
            rightIcon: DSIcons.locationO,
          ),
          DSCell(
            leftIcon: DSIcons.locationO,
            value: '内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容',
            rightIcon: DSIcons.locationO,
          ),
        ],
      ),
      const DSCellGroup(
        title: '只设置标题',
        children: [
          DSCell(
            leftIcon: DSIcons.locationO,
            title: '单元格',
            rightIcon: DSIcons.locationO,
          ),
          DSCell(
            leftIcon: DSIcons.locationO,
            title: '单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格',
            rightIcon: DSIcons.locationO,
          ),
        ],
      ),
      DSCellGroup(
        title: '展示箭头',
        children: [
          DSCell(
            title: '单元格',
            arrowDirection: DSCellArrowDirection.right,
            onPress: handlePress,
          ),
          DSCell(
            title: '单元格',
            value: '内容',
            arrowDirection: DSCellArrowDirection.right,
            onPress: handlePress,
          ),
          DSCell(
            border: false,
            title: '单元格',
            value: '内容',
            arrowDirection: DSCellArrowDirection.down,
            onPress: handlePress,
          ),
        ],
      ),
      const DSCellGroup(
        title: '垂直居中',
        children: [
          DSCell(
            center: true,
            leftIcon: DSIcons.locationO,
            title: '单元格',
            value: '内容',
            label: '描述信息',
            rightIcon: DSIcons.locationO,
          ),
          DSCell(
            center: true,
            leftIcon: DSIcons.locationO,
            title: '单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格单元格',
            value: '内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容',
            label: '描述信息描述信息描述信息描述信息描述信息描述信息描述信息描述信息描述信息',
            rightIcon: DSIcons.locationO,
          ),
        ],
      ),
    ];
  }

  ///
  void handlePress() {}
}
