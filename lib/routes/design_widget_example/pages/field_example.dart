import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

///Field示例样式
mixin FieldExampleStyles {
  ///标题容器样式
  DSViewStyles get titleContainerStyle => DSViewStyles(
    height: 50,
    flexDirection: DSViewStylesFlexDirection.row,
    alignItems: DSViewStylesAlignItems.center,
  );

  ///标题文字样式
  DSTextViewStyles get titleStyle => DSTextViewStyles(color: Color(0xff999999));
}

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetFieldExample)

///Field
class FieldExample extends GetView<dynamic> with FieldExampleStyles {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        title: 'Field 滑块',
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
            DSField(
              label: "文本",
              placeholder: "请输入文本",
            ),
            Row(
              children: [
                Expanded(child: TextField())
              ],
            ),
            Container(
              width: 200,
              child: TextField(),
            ),
//            DSView(
//              styles: super.titleContainerStyle,
//              children: [
//                DSTextView(
//                  text: "基础用法",
//                  styles: super.titleStyle,
//                )
//              ],
//            ),
            DSField(
              placeholder: "请输入",
            ),
          ],
        ),
      ),
    );
  }
}
