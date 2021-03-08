import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

///
mixin ViewExampleStyles {
  ///
  ViewStyles get stackContainerStyles => ViewStyles(
        display: ViewStylesDisplay.stack,
      );

  ///
  ViewStyles get redContainerStyles => ViewStyles(
        position: ViewStylesPosition.absolute,
        top: 50,
        left: 50,
        flexDirection: ViewStylesFlexDirection.row,
        justifyContent: ViewStylesJustifyContent.spaceEvenly,
        alignItems: ViewStylesAlignItems.flexStart,
        flexWrap: ViewStylesFlexWrap.wrap,
        width: 300,
        height: 150,
        borderWidth: 1,
        // overflow: ViewStylesOverflow.hidden,
        // paddingHorizontal: 200,
        // opacity: 0.5,
        // elevation: 100,
        // borderRadius: 150,
        backgroundColor: Colors.red,
        shadow: const BoxShadow(
          color: Colors.green,
          offset: Offset(10, 10),
          blurRadius: 10,
        ),
      );

  ///
  ViewStyles get blueContainerStyles => ViewStyles(
        flexDirection: ViewStylesFlexDirection.column,
        justifyContent: ViewStylesJustifyContent.center,
        alignItems: ViewStylesAlignItems.center,
        width: double.infinity,
        height: 1500,
        // paddingVertical: 50,
        backgroundColor: Colors.blue,
      );

  ///
  ViewStyles get greenChildStyles => ViewStyles(
        // flex: 1,
        width: 50,
        height: 50,
        backgroundColor: Colors.green,
        shadow: const BoxShadow(
          color: Colors.green,
          offset: Offset.zero,
          blurRadius: 10,
        ),
      );

  ///
  ViewStyles get yellowChildStyles => ViewStyles(
        // flex: 1,
        width: 40,
        height: 40,
        backgroundColor: Colors.yellow,
        shadow: const BoxShadow(
          color: Colors.green,
          offset: Offset.zero,
          blurRadius: 10,
        ),
      );
}

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetViewExample)
class ViewExample extends GetView<dynamic> with ViewExampleStyles {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: SingleChildScrollView(
        child: View(
          styles: super.stackContainerStyles,
          children: [
            View(
              styles: super.redContainerStyles,
              children: [
                View(styles: super.greenChildStyles),
                View(styles: super.yellowChildStyles),
                View(styles: super.greenChildStyles),
                View(styles: super.yellowChildStyles),
                View(styles: super.greenChildStyles),
                View(styles: super.yellowChildStyles),
                View(styles: super.greenChildStyles),
                View(styles: super.yellowChildStyles),
                View(styles: super.greenChildStyles),
                View(styles: super.yellowChildStyles),
              ],
            ),
            View(
              styles: super.blueContainerStyles,
              children: [
                View(styles: super.greenChildStyles),
                View(styles: super.yellowChildStyles),
              ],
            ),
          ],
        ),
      ),
    ));
  }
}
