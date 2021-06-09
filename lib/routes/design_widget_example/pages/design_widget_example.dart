import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:styled_widget/styled_widget.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';

import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
import 'package:weclubbing/routes/design_widget_example/pages/examples.dart';

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetExample)
class DesignWidgetExample extends GetView<dynamic> {
  @override
  Widget build(BuildContext context) {
    Widget page({required Widget child}) => Styled.widget(child: child)
        .padding(vertical: 30, horizontal: 20)
        .backgroundColor(const Color(0xFFFFFFFF))
        .constrained(minHeight: MediaQuery.of(context).size.height - (2 * 30))
        .scrollable();

    return Scaffold(
      appBar: const DSNavBar(
        title: 'DesignWidgetExample',
        leftArrow: true,
        safeAreaInsetTop: true,
      ),



      body: SafeArea(
          child: <Widget>[
            Examples(),
      ].toColumn().parent(page)),
    );
  }
}

///
class Examples extends StatelessWidget {
  @override
  Widget build(BuildContext context) => examples
      .map((example) => Example(
            example.name,
            example.routeName,
          ))
      .toList()
      .toColumn();
}

///
class Example extends GetView<dynamic> {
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
    Widget settingsItem({required Widget child}) => Styled.widget(child: child);

    final Widget nameText = Text(
      name,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    ).padding(bottom: 5);

    return settingsItem(
      child: <Widget>[
        ListTile(
          title: nameText,
          onTap: gotoRoute,
        ),
        const Divider(
          height: 1.0,
          color: Color(0xFF888888),
        ),
      ].toColumn(),
    );
  }
}
