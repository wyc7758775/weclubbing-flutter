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
      // appBar: const DSNavBar(
      //   title: 'Touchable 触摸点击',
      //   leftArrow: true,
      //   safeAreaInsetTop: true,
      // ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 500,
              color: Colors.red,
              child: DSTouchable(
                underlayColor: Colors.blue,
                onPress: handlePress,
                child: const DSText(
                  data: 'Touchable press',
                ),
              ),
            ),
            Container(
              height: 500,
              color: Colors.blue,
              child: DSTouchable(
                underlayColor: Colors.blue,
                onLongPress: handleLongPress,
                child: const DSText(
                  data: 'Touchable long press',
                ),
              ),
            ),
            Container(
                height: 500,
                color: Colors.green,
                child: DSTouchable(
                  underlayColor: Colors.blue,
                  onPress: handlePress,
                  onLongPress: handleLongPress,
                  child: const DSText(
                    data: 'Touchable press and long press',
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
