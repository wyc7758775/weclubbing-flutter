// import 'package:flutter/material.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/rate/rate.dart';
// import 'package:weclubbing/design_widgets/steps/steps.dart';
// import 'package:weclubbing/design_widgets/steps/steps_styles.dart';
// import 'package:weclubbing/design_widgets/steps/steps_theme.dart';
// import 'package:weclubbing/design_widgets/text_view/text_view.dart';
// import 'package:weclubbing/design_widgets/text_view/text_view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view.dart';
// import 'package:weclubbing/design_widgets/view/view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view_styles_types.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///Radio示例样式
// mixin StepsExampleStyles {
//   ///标题容器样式
//   DSViewStyles get titleContainerStyle => DSViewStyles(
//       height: 50,
//       flexDirection: DSViewStylesFlexDirection.row,
//       alignItems: DSViewStylesAlignItems.center,
//       marginLeft: 20);
//
//   ///标题文字样式
//   DSTextViewStyles get titleStyle => DSTextViewStyles(color: Color(0xff999999));
// }
//
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetStepsExample)
// class StepsExample extends GetView<dynamic> with StepsExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     Row();
//     return Scaffold(
//       appBar: AppBar(
//         title: const DSTextView(
//           text: "步骤条",
//         ),
//       ),
//       // appBar: const DSNavBar(
//       //   title: "步骤条",
//       // ),
//       body: SingleChildScrollView(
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
//             DSSteps(
//               itemCount: 5,
//               active: 2,
//               isScrollable: false,
//               position: DSStepsPosition.end,
//               styles: DSStepsStyles(
//                 containerStyles:
//                     DSViewStyles(height: 80, backgroundColor: Colors.white),
//               ),
//               itemBuilder: (context, index) {
//                 return DSView(
//                   styles: DSViewStyles(
//                     flex: 1,
//                     flexDirection: DSViewStylesFlexDirection.column,
//                     alignItems: DSViewStylesAlignItems.center,
//                   ),
//                   children: [
//                     DSTextView(
//                       styles: DSTextViewStyles(),
//                       text: "步骤" + (index + 1).toString(),
//                     ),
//                     DSTextView(
//                       styles: DSTextViewStyles(fontSize: 10),
//                       text: "步骤" + (index + 1).toString(),
//                     )
//                   ],
//                 );
//               },
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义样式",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSSteps(
//               itemCount: 5,
//               active: 2,
//               isScrollable: true,
//               styles: DSStepsStyles(
//                 containerStyles: DSViewStyles(
//                   height: 80,
//                 ),
//               ),
//               itemBuilder: (context, index) {
//                 return DSView(
//                   styles: DSViewStyles(
//                     flex: 1,
//                     flexDirection: DSViewStylesFlexDirection.column,
//                     alignItems: DSViewStylesAlignItems.center,
//                   ),
//                   children: [
//                     DSTextView(
//                       styles: DSTextViewStyles(),
//                       text: "步骤" + (index + 1).toString(),
//                     ),
//                     DSTextView(
//                       styles: DSTextViewStyles(fontSize: 10),
//                       text: "步骤" + (index + 1).toString(),
//                     )
//                   ],
//                 );
//               },
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "竖向步骤条",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             Container(
//               height: 500,
//               child: Column(
//                 children: [
//                   Expanded(
//                     child: DSSteps(
//                       itemCount: 5,
//                       active: 2,
//                       isScrollable: false,
//                       direction: DSStepsDirection.vertical,
//                       align: DSStepsAlign.center,
//                       itemBuilder: (context, index) {
//                         return DSView(
//                           styles: DSViewStyles(
//                             padding: 10,
//                             flexDirection: DSViewStylesFlexDirection.column,
//                           ),
//                           children: [
//                             DSTextView(
//                               styles: DSTextViewStyles(color: Colors.green),
//                               text: "【城市】物流状态1",
//                             ),
//                             DSTextView(
//                               styles: DSTextViewStyles(
//                                   color: Colors.green, fontSize: 10),
//                               text: "2020-03-30 19:00",
//                             )
//                           ],
//                         );
//                       },
//                     ),
//                   )
//                 ],
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
