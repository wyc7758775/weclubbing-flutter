import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/password_input/password_input_decoration.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetPasswordInputExample)
class PasswordInputExample extends StatefulWidget {
  @override
  _PasswordInputExampleState createState() => _PasswordInputExampleState();
}

///
class _PasswordInputExampleState extends State<PasswordInputExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(titleText: 'PasswordInput 密码输入框'),
      body: Column(
        children: [
          DSCellGroup(
            title: '基础用法',
            children: [],
          ),
          DSPasswordInput(
            gutter: 0,
          ),
          DSCellGroup(
            title: '间隔',
            children: [],
          ),
          DSPasswordInput(gutter: 10),
          DSCellGroup(
            title: '行',
            children: [],
          ),
          DSPasswordInput(
            decoration: DSPasswordInputUnderlineDecoration.fixedColor(),
          ),
          DSCellGroup(
            title: '圆',
            children: [],
          ),
          DSPasswordInput(
            decoration: DSPasswordInputCirclePinDecoration.fixedColor(),
          ),
        ],
      ),
    );
  }
}
