import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

/// 样式
mixin LayoutExampleStyles {
  ///
  DSViewStyles get containerStyles =>
      DSViewStyles(flexDirection: DSViewStylesFlexDirection.column);

  ///
  DSViewStyles get rowStyles => DSViewStyles(
        height: 40,
        marginBottom: 10,
      );

  ///
  DSViewStyles get colStyles => DSViewStyles(
        height: 40,
        justifyContent: DSViewStylesJustifyContent.center,
        alignItems: DSViewStylesAlignItems.center,
        backgroundColor: Colors.blue,
      );

  ///
  DSTextViewStyles get textStyles => DSTextViewStyles(
        color: Colors.white,
        textAlign: DSTextViewTextAlign.center,
      );
}

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetLayoutExample)
class LayoutExample extends GetView<dynamic> with LayoutExampleStyles {
  ///
  Widget title(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Text(title,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          )),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: DSView(
          styles: super.containerStyles,
          children: [
            ///
            DSRow(
              onPress: () {},
              onLongPress: () {},
              styles: super.rowStyles,
              children: [
                DSCol(
                  flex: 1,
                  onPress: () {},
                  onLongPress: () {},
                  styles: super.colStyles,
                  children: [
                    DSTextView(text: "flex: 1", styles: super.textStyles)
                  ],
                ),
                DSCol(
                  flex: 1,
                  styles: super.colStyles,
                  children: [
                    DSTextView(text: "flex: 1", styles: super.textStyles)
                  ],
                ),
                DSCol(
                  flex: 1,
                  styles: super.colStyles,
                  children: [
                    DSTextView(text: "flex: 1", styles: super.textStyles)
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
