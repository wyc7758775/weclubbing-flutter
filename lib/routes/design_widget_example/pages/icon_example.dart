import 'package:flutter/material.dart' hide Icon, Icons;
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

///
mixin TouchableExampleStyles {
  ///
  ViewStyles get containerStyles => ViewStyles(
        flexDirection: ViewStylesFlexDirection.column,
        justifyContent: ViewStylesJustifyContent.spaceBetween,
        alignItems: ViewStylesAlignItems.flexStart,
        width: double.infinity,
        height: 600,
        paddingHorizontal: 20,
      );
}

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetIconExample)
class TouchableExample extends GetView<dynamic> with TouchableExampleStyles {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: SingleChildScrollView(
        child: View(
          styles: super.containerStyles,
          children: const [
            Icon(
              Icons.addO,
            ),
          ],
        ),
      ),
    ));
  }
}
