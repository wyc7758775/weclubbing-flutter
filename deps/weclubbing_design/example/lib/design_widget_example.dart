import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'constants/page_keys.dart';
import 'examples.dart';

export 'constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetExample,
)
class DesignWidgetExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: 'DesignWidgetExample',
        showLeading: false,
      ),
      body: SafeArea(
        child: ListView.builder(
          itemCount: examples.length,
          itemBuilder: (BuildContext context, int index) {
            final example = examples[index];
            return Example(example.name, example.routeName);
          },
        ),
      ),
    );
  }
}

///
class Example extends StatelessWidget {
  ///
  final String name;

  ///
  final String routeName;

  ///
  const Example(this.name, this.routeName);

  ///
  void gotoRoute() {
    Get.toNamed<dynamic>(routeName);
  }

  @override
  Widget build(BuildContext context) {
    return DSCell(
      title: name,
      showArrow: true,
      onPress: gotoRoute,
    );
  }
}
