import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetPopoverExample,
)
class PopoverExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(titleText: 'Popover 气泡弹出框'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                _buildPopoverButton("右", "右", DSPopoverDirection.right),
                _buildPopoverButton("上", "上", DSPopoverDirection.top),
                _buildPopoverButton("下", "下", DSPopoverDirection.bottom),
                _buildPopoverButton("左", "左", DSPopoverDirection.left),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                _buildPopoverButton("右", "右", DSPopoverDirection.right),
                _buildPopoverButton("上", "上", DSPopoverDirection.top),
                _buildPopoverButton("下", "下", DSPopoverDirection.bottom),
                _buildPopoverButton("左", "左", DSPopoverDirection.left),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                _buildPopoverButton("右", "右", DSPopoverDirection.right),
                _buildPopoverButton("上", "上", DSPopoverDirection.top),
                _buildPopoverButton("下", "下", DSPopoverDirection.bottom),
                _buildPopoverButton("左", "左", DSPopoverDirection.left),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPopoverButton(
    String btnTitle,
    String bodyMessage,
    DSPopoverDirection direction,
  ) {
    return DSPopoverButton(
      allowClick: true,
      clickClose: false,
      direction: direction,
      popoverBuilder: (context) {
        void onPress() {}
        return DSPopoverActions(
          children: <Widget>[
            DSPopoverAction(
              icon: Icons.add,
              text: '新增',
              onPress: onPress,
            ),
            DSPopoverAction(
              icon: Icons.edit,
              text: '修改',
              onPress: onPress,
            ),
            DSPopoverAction(
              icon: Icons.delete,
              text: '删除',
              onPress: onPress,
            ),
            DSPopoverAction(
              icon: Icons.add,
              text: '新增',
              onPress: onPress,
            ),
            DSPopoverAction(
              icon: Icons.edit,
              text: '修改',
              onPress: onPress,
            ),
            DSPopoverAction(
              icon: Icons.delete,
              text: '删除',
              onPress: onPress,
            ),
          ],
        );
      },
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
