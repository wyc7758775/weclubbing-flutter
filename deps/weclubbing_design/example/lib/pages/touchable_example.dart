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
            const SizedBox(height: 200),
            DSTouchable(
              color: Colors.red,
              onTap: handlePress,
              child: Column(
                children: [
                  const DSText(
                    data: 'Touchable press',
                  ),
                  Container(height: 100),
                  DSTouchable(
                    color: Colors.blue,
                    onTap: handlePress,
                    child: const SizedBox(
                      height: 500,
                      child: DSText(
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
