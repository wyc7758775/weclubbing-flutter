import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

/// 样式
mixin PickerExampleStyles {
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
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetPickerExample)
class PickerExample extends StatefulWidget {
  @override
  _PickerExampleState createState() => _PickerExampleState();
}

///
class _PickerExampleState extends State<PickerExample>
    with PickerExampleStyles, TickerProviderStateMixin {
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
        title: 'Picker 选择器',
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
      DSView(
        styles: super.blockStyles,
        child: CupertinoDatePicker(
          onDateTimeChanged: (DateTime value) {},
        ),
      ),
      DSView(
        styles: super.blockStyles,
        child: CupertinoTimerPicker(
          onTimerDurationChanged: (Duration value) {},
        ),
      ),
    ];
  }
}
