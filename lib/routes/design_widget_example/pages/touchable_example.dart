import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/m_logger/m_logger.dart';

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

  ///
  ViewStyles get touchableStyles => ViewStyles(
        padding: 20,
        borderWidth: 1,
        borderRadius: 1000,
        borderColor: Colors.green,
        backgroundColor: Colors.red,
      );
}

///
@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetTouchableExample)
class TouchableExample extends GetView<dynamic> with TouchableExampleStyles {
  ///
  void handlePress() {
    Get.find<MLogger>().logger.v('on press');
  }

  ///
  void handleLongPress() {
    Get.find<MLogger>().logger.v('on long press');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: SingleChildScrollView(
        child: View(
          styles: super.containerStyles,
          children: [
            Touchable(
              underlayColor: Colors.blue,
              styles: super.touchableStyles,
              onPress: handlePress,
              onLongPress: handleLongPress,
              child: const TextView(
                text: 'Touchable',
              ),
            )
          ],
        ),
      ),
    ));
  }
}
