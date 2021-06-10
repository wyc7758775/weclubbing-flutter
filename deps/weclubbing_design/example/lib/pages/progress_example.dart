// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/progress/progress.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// /// progress示例样式
// mixin ProgressExampleStyles {
//   ///标题容器样式
//   DSViewStyles get titleContainerStyle => DSViewStyles(
//         height: 50,
//         flexDirection: DSViewStylesFlexDirection.row,
//         alignItems: DSViewStylesAlignItems.center,
//       );
//
//   ///标题文字样式
//   DSTextViewStyles get titleStyle =>
//       DSTextViewStyles(color: const Color(0xff999999));
// }
//
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetProgressExample)
//
// /// progress 示例
// class ProgressExample extends GetView<dynamic> with ProgressExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'progress 进度条',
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
//             DSProgress(
//               value: 50,
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "线条粗细",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSProgress(
//               value: 50,
//               styles: DSProgressStyles(
//                   trackStyles: DSViewStyles(height: 10),
//                   progressStyles: DSViewStyles(height: 10)),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "置灰",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSProgress(
//               value: 50,
//               inActive: false,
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
//             DSProgress(
//               text: "橙色",
//               value: 30,
//               styles: DSProgressStyles(
//                 labelContainerStyles: DSViewStyles(
//                   backgroundColor: Colors.orange,
//                 ),
//                 progressStyles: DSViewStyles(
//                   backgroundColor: Colors.orange,
//                 ),
//               ),
//             ),
//             DSProgress(
//               text: "红色",
//               value: 50,
//               styles: DSProgressStyles(
//                 labelContainerStyles: DSViewStyles(
//                   backgroundColor: Colors.red,
//                 ),
//                 progressStyles: DSViewStyles(
//                   backgroundColor: Colors.red,
//                 ),
//               ),
//             ),
//             DSProgress(
//               text: "紫色",
//               value: 70,
//               styles: DSProgressStyles(
//                 labelContainerStyles: DSViewStyles(
//                   backgroundColor: Colors.purple,
//                 ),
//                 progressStyles: DSViewStyles(
//                   backgroundColor: Colors.purple,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
