import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetTextInputFormatterExample,
)
class TextInputFormatterExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DSNavBar(titleText: 'DSTextInputFormatterExample 文字输入格式化'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ...renderExample(context),
            ...renderExample2(context),
            ...renderExample3(context),
            ...renderExample4(context),
            ...renderExample5(context),
            ...renderExample6(context),
            ...renderExample7(context),
          ],
        ),
      ),
    );
  }

  ///
  List<Widget> renderExample(BuildContext context) {
    final _mask1 = '[000]';
    final _mask2 = '000[000]';
    final _mask3 = '000[000]000';
    final _mask4 = '000[000][000]000';
    final _mask5 = '000[000]000[000]000';
    return [
      TextField(
        decoration: InputDecoration(labelText: _mask1),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask1),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask2),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask2),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask3),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask3),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask4),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask4),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask5),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask5),
        ],
      ),
    ];
  }

  ///
  List<Widget> renderExample2(BuildContext context) {
    final _mask1 = '[999]';
    final _mask2 = '000[999]';
    final _mask3 = '000[999]000';
    final _mask4 = '000[999][999]000';
    final _mask5 = '000[999]000[999]000';
    return [
      TextField(
        decoration: InputDecoration(labelText: _mask1),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask1),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask2),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask2),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask3),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask3),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask4),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask4),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask5),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask5),
        ],
      ),
    ];
  }

  ///
  List<Widget> renderExample3(BuildContext context) {
    final _mask1 = '[AAA]';
    final _mask2 = '000[AAA]';
    final _mask3 = '000[AAA]000';
    final _mask4 = '000[AAA][AAA]000';
    final _mask5 = '000[AAA]000[AAA]000';
    return [
      TextField(
        decoration: InputDecoration(labelText: _mask1),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask1),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask2),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask2),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask3),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask3),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask4),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask4),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask5),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask5),
        ],
      ),
    ];
  }

  ///
  List<Widget> renderExample4(BuildContext context) {
    final _mask1 = '[aaa]';
    final _mask2 = '000[aaa]';
    final _mask3 = '000[aaa]000';
    final _mask4 = '000[aaa][aaa]000';
    final _mask5 = '000[aaa]000[aaa]000';
    return [
      TextField(
        decoration: InputDecoration(labelText: _mask1),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask1),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask2),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask2),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask3),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask3),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask4),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask4),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask5),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask5),
        ],
      ),
    ];
  }

  ///
  List<Widget> renderExample5(BuildContext context) {
    final _mask1 = '[###]';
    final _mask2 = '000[###]';
    final _mask3 = '000[###]000';
    final _mask4 = '000[###][###]000';
    final _mask5 = '000[###]000[###]000';
    return [
      TextField(
        decoration: InputDecoration(labelText: _mask1),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask1),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask2),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask2),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask3),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask3),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask4),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask4),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask5),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask5),
        ],
      ),
    ];
  }

  ///
  List<Widget> renderExample6(BuildContext context) {
    final _mask1 = '[***]';
    final _mask2 = '000[***]';
    final _mask3 = '000[***]000';
    final _mask4 = '000[***][***]000';
    final _mask5 = '000[***]000[***]000';
    return [
      TextField(
        decoration: InputDecoration(labelText: _mask1),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask1),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask2),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask2),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask3),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask3),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask4),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask4),
        ],
      ),
      TextField(
        decoration: InputDecoration(labelText: _mask5),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask5),
        ],
      ),
    ];
  }

  ///
  List<Widget> renderExample7(BuildContext context) {
    final _mask1 = '[000][999][AAA][aaa][###][***]';
    return [
      TextField(
        decoration: InputDecoration(labelText: _mask1),
        inputFormatters: [
          DSTextInputMaskFormatter(mask: _mask1),
        ],
      ),
    ];
  }
}
