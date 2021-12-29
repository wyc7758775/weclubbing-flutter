import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetImageExample,
)
class ImageExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(titleText: 'Image 图片'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            DSImage.network(
              "",
              width: 100,
              height: 100,
            ),
            DSImage.network(
              "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?${DateTime.now().millisecondsSinceEpoch}",
              width: 100,
              height: 100,
            ),
            DSImage.network(
              "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?${DateTime.now().millisecondsSinceEpoch}",
              width: 200,
              height: 200,
              // radius: 20,
            ),
            DSImage.network(
              "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?${DateTime.now().millisecondsSinceEpoch}",
              width: 300,
              height: 300,
              // radius: 20,
              // round: true,
            )
          ],
        ),
      ),
    );
  }
}
