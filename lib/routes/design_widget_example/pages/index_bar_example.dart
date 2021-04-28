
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
mixin IndexBarExampleStyles {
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

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetIndexBarExample)
class IndexBarExample extends StatefulWidget{

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return IndexBarExampleState();
  }

}

class IndexBarExampleState extends State<IndexBarExample> with IndexBarExampleStyles {

  int index = 1;

  List<String> items = ["A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        title: 'IndexBar 索引栏',
        leftArrow: true,
        safeAreaInsetTop: true,
      ),
      body: Column(
        children: [
          Expanded(child: DSIndexBar(
            items: items.map((item) =>
                DSIndexBarItem(index: item, title: item, items: ["文本","本文","文本"])).toList(),
          ),),
        ],
      ),
    );
  }
}
