
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/layout/layout.dart';
import 'package:weclubbing/design_widgets/layout/layout_item.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetLayoutExample)
class LayoutExample extends GetView<dynamic>{

  Widget title(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child:
      Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Layout(
                styles: DSViewStyles(
                    height: 400,
                ),
                children: [
                  LayoutItem(
                    span: 2,
                    offset: 2,
                    styles: DSViewStyles(
                        height: 200,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.red
                    ),
                    child: DSTextView(text: "aa",),
                  ),
                  LayoutItem(
                    span: 4,
                    offset: 4,
                    styles: DSViewStyles(
                        height: 200,
                        justifyContent: DSViewStylesJustifyContent.center,
                        alignItems: DSViewStylesAlignItems.center,
                        backgroundColor: Colors.yellow
                    ),
                    child: DSTextView(text: "aa",),
                  )
                ]),
          ],
        ),
      ),
    );
  }

}