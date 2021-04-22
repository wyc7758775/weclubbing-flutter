import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/text_view/text_view.dart';
import 'package:weclubbing/design_widgets/text_view/text_view_styles.dart';
import 'package:weclubbing/design_widgets/view/view.dart';
import 'package:weclubbing/design_widgets/view/view_styles.dart';
import 'package:weclubbing/design_widgets/view/view_styles_types.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

///Radio示例样式
mixin SwipeExampleStyles {
  ///标题容器样式
  DSViewStyles get titleContainerStyle => DSViewStyles(
        height: 50,
        marginLeft: 20,
        flexDirection: DSViewStylesFlexDirection.row,
        alignItems: DSViewStylesAlignItems.center,
      );

  ///标题文字样式
  DSTextViewStyles get titleStyle => DSTextViewStyles(color: Color(0xff999999));
}

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetSwipeExample)
class SwipeExample extends GetView<dynamic> with SwipeExampleStyles {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const DSNavBar(
          title: 'NoticeBar 通知栏',
          leftArrow: true,
          safeAreaInsetTop: true,
        ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSView(
              styles: super.titleContainerStyle,
              children: [
                DSTextView(
                  text: "基础用法",
                  styles: super.titleStyle,
                ),
              ],
            ),
            DSSwipe(
              imageList: [
                "https://images.tmtpost.com/uploads/images/2019/05/20190515105802283.jpg",
                "https://pic.17qq.com/img_biaoqing/85444342.jpeg",
                "https://inews.gtimg.com/newsapp_match/0/8386734743/0.jpg",
                "https://s.glen.cn/Upload/r1/054101015C8C827D8B6C068C230A8725.jpg",
              ],
              indicatorPosition: AxisDirection.left,
            )
          ],
        ),
      ),
    );
  }
}
