import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetDropdownMenuExample,
)
class DropdownMenuExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(titleText: 'DropdownMenu 下拉菜单'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                _buildDropdownMenuButton("右", "右"),
                _buildDropdownMenuButton("上", "上"),
                _buildDropdownMenuButton("下", "下"),
                _buildDropdownMenuButton("左", "左"),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                _buildDropdownMenuButton("右", "右"),
                _buildDropdownMenuButton("上", "上"),
                _buildDropdownMenuButton("下", "下"),
                _buildDropdownMenuButton("左", "左"),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                _buildDropdownMenuButton("右", "右"),
                _buildDropdownMenuButton("上", "上"),
                _buildDropdownMenuButton("下", "下"),
                _buildDropdownMenuButton("左", "左"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownMenuButton(
    String btnTitle,
    String bodyMessage,
  ) {
    return DSDropdownMenuButton(
      dropdownMenuBuilder: (_, cancel) => Container(
        width: 100,
        height: 400,
        color: Colors.red,
        alignment: Alignment.bottomCenter,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DSButton(
              text: '关闭',
              onPress: cancel,
            ),
          ],
        ),
      ),
      builder: (_, show) => DSButton(
        type: DSButtonType.normal,
        text: btnTitle,
        onPress: show,
      ),
      activeBuilder: (_, show) => DSButton(
        type: DSButtonType.primary,
        text: btnTitle,
        onPress: show,
      ),
    );
  }
}
