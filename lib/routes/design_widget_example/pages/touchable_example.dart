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
  DSViewStyles get containerStyles => DSViewStyles(
        flexDirection: DSViewStylesFlexDirection.column,
        justifyContent: DSViewStylesJustifyContent.spaceBetween,
        alignItems: DSViewStylesAlignItems.flexStart,
        width: double.infinity,
        height: 1000,
        paddingHorizontal: 20,
      );

  ///
  DSViewStyles get touchableStyles => DSViewStyles(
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
        child: DSView(
          styles: super.containerStyles,
          children: [
            DSTouchable(
              underlayColor: Colors.blue,
              styles: super.touchableStyles,
              onPress: handlePress,
              child: const DSTextView(
                text: 'Touchable press',
              ),
            ),
            DSTouchable(
              underlayColor: Colors.blue,
              styles: super.touchableStyles,
              onLongPress: handleLongPress,
              child: const DSTextView(
                text: 'Touchable long press',
              ),
            ),
            DSTouchable(
              underlayColor: Colors.blue,
              styles: super.touchableStyles,
              onPress: handlePress,
              onLongPress: handleLongPress,
              child: const DSTextView(
                text: 'Touchable press and long press',
              ),
            )
          ],
        ),
      ),
    ));
  }
}
