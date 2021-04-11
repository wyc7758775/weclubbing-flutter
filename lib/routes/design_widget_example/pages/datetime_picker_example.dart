import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

/// 样式
mixin DatetimePickerExampleStyles {
  ///
  DSViewStyles get containerStyles => DSViewStyles(
        width: double.infinity,
        flexDirection: DSViewStylesFlexDirection.column,
      );

  ///
  DSViewStyles get blockStyles => DSViewStyles(
        display: DSViewStylesDisplay.block,
        height: 250,
      );

  ///
  DSViewStyles get rowStyles => DSViewStyles(
        height: 250,
      );
}

///
@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetDatetimePickerExample)
class DatetimePickerExample extends StatefulWidget {
  @override
  _DatetimePickerExampleState createState() => _DatetimePickerExampleState();
}

///
class _DatetimePickerExampleState extends State<DatetimePickerExample>
    with DatetimePickerExampleStyles, TickerProviderStateMixin {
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
      appBar: const DSNavBar(
        title: 'DatetimePicker 时间选择',
        leftArrow: true,
        safeAreaInsetTop: true,
      ),
      body: SingleChildScrollView(
        child: DSView(
          styles: super.containerStyles,
          children: renderExample(),
        ),
      ),
    );
  }

  ///
  List<Widget> renderExample() {
    return [
      const DSCellGroup(
        border: false,
        title: '基础用法',
        children: [],
      ),
      const DSDatetimePicker(
        showToolbar: true,
      ),
    ];
  }
}
