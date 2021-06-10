import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetImageExample,
)
class TouchableExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: const DSNavBar(
      //   title: 'Image 图片',
      //   leftArrow: true,
      //   safeAreaInsetTop: true,
      // ),
      body: Column(
        children: [
          DSImage(
            "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?${DateTime.now().millisecondsSinceEpoch}",
            width: 100,
            height: 100,
          ),
          DSImage(
            "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?${DateTime.now().millisecondsSinceEpoch}",
            width: 100,
            height: 100,
            radius: 20,
          ),
          DSImage(
            "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?${DateTime.now().millisecondsSinceEpoch}",
            width: 100,
            height: 100,
            radius: 20,
            round: true,
          )
        ],
      ),
    );
  }
}
