// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing/design_widgets/circle_progress/circle_progress.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// /// progress示例样式
// mixin CircleProgressExampleStyles {
//   ///标题容器样式
//   DSViewStyles get titleContainerStyle => DSViewStyles(
//         height: 50,
//         flexDirection: DSViewStylesFlexDirection.row,
//         alignItems: DSViewStylesAlignItems.center,
//       );
//
//   /// 样式定制样式
//   DSViewStyles get customContainerStyle => DSViewStyles(
//         display: DSViewStylesDisplay.flex,
//         justifyContent: DSViewStylesJustifyContent.spaceAround,
//         alignItems: DSViewStylesAlignItems.flexEnd,
//         marginBottom: 20,
//       );
//
//   ///标题文字样式
//   DSTextViewStyles get titleStyle =>
//       DSTextViewStyles(color: const Color(0xff999999));
// }
//
// @GetXRouteGetPage(
//     name: DesignWidgetExamplePageKeys.designWidgetCircleProgressExample)
//
// /// progress 示例
// class CircleProgressExample extends StatefulWidget {
//   @override
//   _CircleProgressExampleState createState() => _CircleProgressExampleState();
// }
//
// class _CircleProgressExampleState extends State<CircleProgressExample>
//     with CircleProgressExampleStyles {
//   double value = 0.8;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'CircleProgress 进度条',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "基础用法",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSCircleProgress(
//               value: value,
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "样式定制",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSView(
//               styles: super.customContainerStyle,
//               children: [
//                 DSCircleProgress(
//                   value: value,
//                   strokeWidth: 8,
//                   text: "宽度定制",
//                 ),
//                 DSCircleProgress(
//                   value: value,
//                   color: Colors.red,
//                   text: "颜色定制",
//                 ),
//                 DSCircleProgress(
//                   value: value,
//                   colors: [Colors.blue, Colors.cyanAccent, Colors.blue],
//                   text: "渐变色",
//                 ),
//               ],
//             ),
//             DSView(
//               styles: super.customContainerStyle,
//               children: [
//                 DSCircleProgress(
//                   value: value,
//                   text: "逆时针",
//                   clockwise: false,
//                   color: Colors.green,
//                 ),
//                 DSCircleProgress(
//                   value: value,
//                   color: Colors.purple,
//                   text: "颜色定制",
//                   clockwise: false,
//                   size: 150,
//                 ),
//               ],
//             ),
//             DSView(
//               styles: super.customContainerStyle,
//               children: [
//                 DSTouchable(
//                   onPress: () {
//                     if (value < 1) {
//                       value += 0.2;
//                       setState(() {});
//                     }
//                   },
//                   styles: DSViewStyles(
//                       padding: 20,
//                       backgroundColor: Colors.green,
//                       marginRight: 20),
//                   child: const DSTextView(text: "增加"),
//                 ),
//                 DSTouchable(
//                   onPress: () {
//                     if (value > 0) {
//                       value -= 0.2;
//                       setState(() {});
//                     }
//                   },
//                   styles: DSViewStyles(
//                       padding: 20,
//                       backgroundColor: Colors.red,
//                       marginRight: 20),
//                   child: const DSTextView(text: "减少"),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
