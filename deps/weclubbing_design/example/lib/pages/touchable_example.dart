import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetTouchableExample,
)
class TouchableExample extends StatelessWidget {
  ///
  void handlePress() {}

  ///
  void handleLongPress() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: 'Touchable 触摸',
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            DSTouchable(
              onPress: handlePress,
              child: const DSText(
                data: 'Touchable press',
              ),
            ),
            DSTouchable(
              onPress: handlePress,
              child: Column(
                children: [
                  Container(
                    height: 100,
                    alignment: Alignment.center,
                    child: const DSText(
                      data: 'Touchable press',
                    ),
                  ),
                  DSTouchable(
                    onPress: handlePress,
                    child: Container(
                      height: 100,
                      alignment: Alignment.center,
                      child: const DSText(
                        data: 'Touchable2 press',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
