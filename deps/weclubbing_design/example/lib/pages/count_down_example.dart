// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
//
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
//
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// /// 样式
// mixin CountDownExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
//
//   ///
//   DSTextViewStyles get textStyles => DSTextViewStyles(
//         color: Colors.black,
//         textAlign: DSTextViewTextAlign.center,
//       );
// }
//
// ///
// @GetXRouteGetPage(
//     name: DesignWidgetExamplePageKeys.designWidgetCountDownExample)
// class CountDownExample extends StatefulWidget {
//   @override
//   _CountDownExampleState createState() => _CountDownExampleState();
// }
//
// ///
// class _CountDownExampleState extends State<CountDownExample>
//     with CountDownExampleStyles {
//   final _controller = DSCountdownController();
//
//   @override
//   void dispose() {
//     super.dispose();
//     _controller.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'CountDown 倒计时',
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
//       DSCellGroup(
//         title: '基础用法',
//         children: [
//           DSCell(
//             titleWidget: const DSCountdown(
//               time: Duration(seconds: 10),
//             ),
//           ),
//         ],
//       ),
//       DSCellGroup(
//         title: '自定义格式',
//         children: [
//           DSCell(
//             titleWidget: DSCountdown(
//               controller: _controller,
//               time: const Duration(days: 30),
//               format: "dd 天 HH 时 mm 分 ss 秒",
//             ),
//           ),
//         ],
//       ),
//     ];
//   }
// }
