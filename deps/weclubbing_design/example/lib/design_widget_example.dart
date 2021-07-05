import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'constants/page_keys.dart';
import 'examples.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetExample,
)
class DesignWidgetExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final children = examples
        .map((example) => Example(
              example.name,
              example.routeName,
            ))
        .toList();
    return Scaffold(
      appBar: const DSNavBar(
        titleText: 'DesignWidgetExample',
        showLeading: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: children,
          ),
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
    final Widget nameText = DSText(data: name);

    return Column(
      children: <Widget>[
        ListTile(
          title: nameText,
          onTap: gotoRoute,
        ),
        const DSDivider(),
      ],
    );
  }
}
