import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

/// 样式
mixin CellExampleStyles {
  ///
  DSViewStyles get containerStyles => DSViewStyles(
        width: double.infinity,
        flexDirection: DSViewStylesFlexDirection.column,
      );
}

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetGridExample)
class CellExample extends GetView<dynamic> with CellExampleStyles {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const DSTextView(text: 'Grid 宫格')),
      body: SingleChildScrollView(
        child: DSView(
          styles: super.containerStyles,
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
        children: [],
      ),
      DSGrid(
        children: [
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
        ],
      ),
      const DSCellGroup(
        title: '可点击',
        children: [],
      ),
      DSGrid(
        children: [
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
            onPress: handlePress,
            onLongPress: handleLongPress,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
            onPress: handlePress,
            onLongPress: handleLongPress,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
            onPress: handlePress,
            onLongPress: handleLongPress,
          ),
        ],
      ),
      const DSCellGroup(
        title: '自定义列数',
        children: [],
      ),
      DSGrid(
        columnNum: 3,
        children: [
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
        ],
      ),
      const DSCellGroup(
        title: '正方形格子',
        children: [],
      ),
      DSGrid(
        square: true,
        children: [
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            badge: "Hot",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            dot: true,
            icon: DSIcons.photoO,
          ),
        ],
      ),
    ];
  }

  /// 点击
  void handlePress() {}

  /// 长按
  void handleLongPress() {}
}
