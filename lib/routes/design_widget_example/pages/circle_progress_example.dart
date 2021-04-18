
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/design_widgets/circle_progress/circle_progress.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';


/// progress示例样式
mixin CircleProgressExampleStyles {
  ///标题容器样式
  DSViewStyles get titleContainerStyle => DSViewStyles(
    height: 50,
    flexDirection: DSViewStylesFlexDirection.row,
    alignItems: DSViewStylesAlignItems.center,
  );

  /// 样式定制样式
  DSViewStyles get customContainerStyle => DSViewStyles(
    display: DSViewStylesDisplay.flex,
    justifyContent: DSViewStylesJustifyContent.spaceAround
  );

  ///标题文字样式
  DSTextViewStyles get titleStyle => DSTextViewStyles(color: const Color(0xff999999));
}
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetCircleProgressExample)
/// progress 示例
class CircleProgressExample extends GetView<dynamic> with CircleProgressExampleStyles {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        title: 'CircleProgress 进度条',
        leftArrow: true,
        safeAreaInsetTop: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSView(
              styles: super.titleContainerStyle,
              children: [
                DSTextView(
                  text: "基础用法",
                  styles: super.titleStyle,
                )
              ],
            ),
            DSCircleProgress(
              value: 0.8,
            ),
            DSView(
              styles: super.titleContainerStyle,
              children: [
                DSTextView(
                  text: "样式定制",
                  styles: super.titleStyle,
                )
              ],
            ),
            DSView(
              styles: super.customContainerStyle,
              children: [
                DSCircleProgress(
                  value: 0.8,
                  strokeWidth: 10,
                  text: "宽度定制",
                ),
                DSCircleProgress(
                  value: 0.8,
                  color: Colors.red,
                  text: "颜色定制",
                ),
                DSCircleProgress(
                  value: 0.8,
                  colors: [Colors.blue,Colors.cyanAccent],
                  text: "渐变色",
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}