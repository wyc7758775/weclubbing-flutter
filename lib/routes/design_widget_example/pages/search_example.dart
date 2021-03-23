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

  ///
  DSViewStyles get rowStyles => DSViewStyles(
        height: 100,
        justifyContent: DSViewStylesJustifyContent.center,
        alignItems: DSViewStylesAlignItems.center,
      );

  ///
  DSViewStyles get colStyles => DSViewStyles(
        justifyContent: DSViewStylesJustifyContent.center,
        alignItems: DSViewStylesAlignItems.center,
      );

  ///
  DSTextViewStyles get textStyles => DSTextViewStyles(
        color: Colors.black,
        textAlign: DSTextViewTextAlign.center,
      );
}

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetSearchExample)
class CellExample extends GetView<dynamic> with CellExampleStyles {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const DSTextView(text: 'Search 搜索')),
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
        children: [
          DSSearch(
            value: "基础用法",
            placeholder: "请输入搜索关键字",
          ),
        ],
      ),
      const DSCellGroup(
        title: '事件监听',
        children: [
          DSSearch(
            placeholder: "请输入搜索关键字",
            showAction: true,
          ),
        ],
      ),
      const DSCellGroup(
        title: '搜索框内容对齐',
        children: [
          DSSearch(
            inputAlign: DSSearchInputAlign.center,
            placeholder: "请输入搜索关键字",
          ),
        ],
      ),
      const DSCellGroup(
        title: '错误',
        children: [
          DSSearch(
            error: true,
            showAction: true,
            label: "地址",
            rightIcon: DSIcons.search,
            placeholder: "请输入搜索关键字",
          ),
        ],
      ),
      const DSCellGroup(
        title: '只读搜索框',
        children: [
          DSSearch(
            readonly: true,
            placeholder: "请输入搜索关键字",
          ),
        ],
      ),
      const DSCellGroup(
        title: '禁用搜索框',
        children: [
          DSSearch(
            disabled: true,
            placeholder: "请输入搜索关键字",
          ),
        ],
      ),
      const DSCellGroup(
        title: '自定义背景颜色',
        children: [
          DSSearch(
            shape: DSSearchShape.round,
            background: Colors.green,
            placeholder: "请输入搜索关键字",
          ),
        ],
      ),
      const DSCellGroup(
        title: '自定义按钮',
        children: [
          DSSearch(
            showAction: true,
            label: "地址",
            rightIcon: DSIcons.search,
            placeholder: "请输入搜索关键字",
          ),
        ],
      ),
    ];
  }
}
