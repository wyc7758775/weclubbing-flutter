import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetSwitchExample,
)
class SwitchExample extends StatefulWidget {
  @override
  _SwitchExampleState createState() => _SwitchExampleState();
}

///
class _SwitchExampleState extends State<SwitchExample> {
  bool _switchValue = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: const DSNavBar(titleText: 'Switch 开关'),
      body: SingleChildScrollView(
        child: Column(children: renderExample(context)),
      ),
    );
  }

  ///
  List<Widget> renderExample(BuildContext context) {
    return [
      DSCellGroup(
        title: '基础用法',
        children: [
          DSCell(
            title: "基础用法",
            rightIconWidget: DSSwitch(
              value: _switchValue,
              onChange: handleChange,
            ),
          ),
          DSCell(
            title: '禁用状态',
            rightIconWidget: DSSwitch(
              disabled: true,
              value: _switchValue,
              onChange: handleChange,
            ),
          ),
          DSCell(
            title: '加载状态',
            rightIconWidget: DSSwitch(
              loading: true,
              value: _switchValue,
              onChange: handleChange,
            ),
          ),
          DSSwitchTheme(
            data: DSSwitchTheme.of(context).merge(
              DSSwitchThemeData(
                switchSize: 36,
                switchWidth: 80,
                switchHeight: 40,
                switchInactiveColor: Colors.red,
                switchActiveColor: Colors.green,
              ),
            ),
            child: DSCell(
              title: '自定义大小颜色',
              rightIconWidget: DSSwitch(
                value: _switchValue,
                onChange: handleChange,
              ),
            ),
          ),
        ],
      ),
    ];
  }

  void handleChange({required bool value}) {
    setState(() {
      _switchValue = value;
    });
  }
}
