`import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetDatetimePickerExample,
)
class DatetimePickerExample extends StatefulWidget {
  @override
  _DatetimePickerExampleState createState() => _DatetimePickerExampleState();
}

///
class _DatetimePickerExampleState extends State<DatetimePickerExample> {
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
      appBar: const DSNavBar(titleText: 'DatetimePicker 时间选择器'),
      body: SingleChildScrollView(
        child: Column(children: renderExample()),
      ),
    );
  }

  ///
  List<Widget> renderExample() {
    return [
      DSCellGroup(
        border: false,
        title: '弹框',
        children: [
          DSCell(
            title: '选择年月日',
            arrowDirection: DSCellArrowDirection.right,
            onPress: () {
              DSDatetimePicker.show(
                type: DSDatetimePickerType.date,
                title: '选择年月日',
              );
            },
          ),
          DSCell(
            title: '选择年月',
            arrowDirection: DSCellArrowDirection.right,
            onPress: () {
              DSDatetimePicker.show(
                type: DSDatetimePickerType.yearMonth,
                title: '选择年月',
              );
            },
          ),
          DSCell(
            title: '选择月日',
            arrowDirection: DSCellArrowDirection.right,
            onPress: () {
              DSDatetimePicker.show(
                type: DSDatetimePickerType.monthDay,
                title: '选择月日',
              );
            },
          ),
          DSCell(
            title: '选择时间',
            arrowDirection: DSCellArrowDirection.right,
            onPress: () {
              DSDatetimePicker.show(
                type: DSDatetimePickerType.time,
                title: '选择时间',
              );
            },
          ),
          DSCell(
            title: '选择完整时间',
            arrowDirection: DSCellArrowDirection.right,
            onPress: () {
              DSDatetimePicker.show(
                title: '选择完整时间',
              );
            },
          ),
          DSCell(
            title: '选择年月日小时',
            arrowDirection: DSCellArrowDirection.right,
            onPress: () {
              DSDatetimePicker.show(
                type: DSDatetimePickerType.dateHour,
                title: '选择年月日小时',
              );
            },
          ),
        ],
      ),
      const DSCellGroup(
        border: false,
        title: '选择年月日',
        children: [],
      ),
      const DSDatetimePicker(
        type: DSDatetimePickerType.date,
        title: '选择年月日',
        showToolbar: true,
      ),
      const DSCellGroup(
        border: false,
        title: '选择年月',
        children: [],
      ),
      const DSDatetimePicker(
        type: DSDatetimePickerType.yearMonth,
        title: '选择年月',
        showToolbar: true,
      ),
      const DSCellGroup(
        border: false,
        title: '选择月日',
        children: [],
      ),
      const DSDatetimePicker(
        type: DSDatetimePickerType.monthDay,
        title: '选择月日',
        showToolbar: true,
      ),
      const DSCellGroup(
        border: false,
        title: '选择时间',
        children: [],
      ),
      const DSDatetimePicker(
        type: DSDatetimePickerType.time,
        title: '选择时间',
        showToolbar: true,
      ),
      const DSCellGroup(
        border: false,
        title: '选择完整时间',
        children: [],
      ),
      const DSDatetimePicker(
        title: '选择完整时间',
        showToolbar: true,
      ),
      const DSCellGroup(
        border: false,
        title: '选择年月日小时',
        children: [],
      ),
      const DSDatetimePicker(
        type: DSDatetimePickerType.dateHour,
        title: '选择年月日小时',
        showToolbar: true,
      ),
    ];
  }
}
