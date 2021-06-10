// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
//
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
//
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// /// 样式
// mixin DatetimePickerExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
// }
//
// ///
// @GetXRouteGetPage(
//     name: DesignWidgetExamplePageKeys.designWidgetDatetimePickerExample)
// class DatetimePickerExample extends StatefulWidget {
//   @override
//   _DatetimePickerExampleState createState() => _DatetimePickerExampleState();
// }
//
// ///
// class _DatetimePickerExampleState extends State<DatetimePickerExample>
//     with DatetimePickerExampleStyles {
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'DatetimePicker 时间选择',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         child: DSView(
//           styles: super.containerStyles,
//           children: renderExample(),
//         ),
//       ),
//     );
//   }
//
//   ///
//   List<Widget> renderExample() {
//     return [
//       const DSCellGroup(
//         border: false,
//         title: '选择年月日',
//         children: [],
//       ),
//       const DSDatetimePicker(
//         type: DSDatetimePickerType.date,
//         title: '选择年月日',
//         showToolbar: true,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '选择年月',
//         children: [],
//       ),
//       const DSDatetimePicker(
//         type: DSDatetimePickerType.yearMonth,
//         title: '选择年月',
//         showToolbar: true,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '选择月日',
//         children: [],
//       ),
//       const DSDatetimePicker(
//         type: DSDatetimePickerType.monthDay,
//         title: '选择月日',
//         showToolbar: true,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '选择时间',
//         children: [],
//       ),
//       const DSDatetimePicker(
//         type: DSDatetimePickerType.time,
//         title: '选择时间',
//         showToolbar: true,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '选择完整时间',
//         children: [],
//       ),
//       const DSDatetimePicker(
//         title: '选择完整时间',
//         showToolbar: true,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '选择年月日小时',
//         children: [],
//       ),
//       const DSDatetimePicker(
//         type: DSDatetimePickerType.dateHour,
//         title: '选择年月日小时',
//         showToolbar: true,
//       ),
//     ];
//   }
// }
