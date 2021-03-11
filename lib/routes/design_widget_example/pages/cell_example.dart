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
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetCellExample)
class CellExample extends GetView<dynamic> with CellExampleStyles {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: DSTextView(text: 'Cell 单元格')),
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
      const CellGroup(
        title: '基础用法',
      ),
    ];
  }
}
