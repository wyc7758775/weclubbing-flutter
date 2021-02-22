import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route/get_x_route.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

///
mixin ViewExampleStyles {
  ///
  ViewStyles get stackContainerStyles => ViewStyles(
        layout: StylesheetLayoutStyles(
          display: StylesheetDisplay.stack,
        ),
      );

  ///
  ViewStyles get redContainerStyles => ViewStyles(
        layout: StylesheetLayoutStyles(
          position: StylesheetPosition.absolute,
          top: 50,
          left: 50,
          flexDirection: StylesheetFlexDirection.row,
          justifyContent: StylesheetJustifyContent.spaceEvenly,
          alignItems: StylesheetAlignItems.flexStart,
          flexWrap: StylesheetFlexWrap.wrap,
          width: 300,
          height: 150,
          borderWidth: 1,
          overflow: StylesheetOverflow.hidden,
          // paddingHorizontal: 200,
        ),
        // opacity: 0.5,
        // elevation: 100,
        // borderRadius: 150,
        backgroundColor: Colors.red,
      );

  ///
  ViewStyles get blueContainerStyles => ViewStyles(
        layout: StylesheetLayoutStyles(
          flexDirection: StylesheetFlexDirection.column,
          justifyContent: StylesheetJustifyContent.center,
          alignItems: StylesheetAlignItems.center,
          width: double.infinity,
          height: 1500,
          // paddingVertical: 50,
        ),
        backgroundColor: Colors.blue,
      );

  ///
  ViewStyles get greenChildStyles => ViewStyles(
        layout: StylesheetLayoutStyles(
          // flex: 1,
          width: 50,
          height: 50,
        ),
        backgroundColor: Colors.green,
      );

  ///
  ViewStyles get yellowChildStyles => ViewStyles(
        layout: StylesheetLayoutStyles(
          // flex: 1,
          width: 40,
          height: 40,
        ),
        backgroundColor: Colors.yellow,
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
