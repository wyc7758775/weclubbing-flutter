// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
//
// import 'package:weclubbing/commons/get_x/get_x.dart';
//
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
//
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// /// 样式
// mixin LayoutExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
//
//   ///
//   DSViewStyles get rowStyles => DSViewStyles(
//         padding: 10,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         backgroundColor: Colors.red,
//       );
//
//   ///
//   DSViewStyles get row2Styles => rowStyles.copyWith(
//         backgroundColor: Colors.green,
//       );
//
//   ///
//   DSViewStyles get colStyles => DSViewStyles(
//         minHeight: 60,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         backgroundColor: Colors.blue,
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
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetLayoutExample)
// class LayoutExample extends GetView<dynamic> with LayoutExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Layout 布局',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         child: DSView(
//           styles: super.containerStyles,
//           children: [
//             DSTextView(text: "不可点击", styles: super.textStyles),
//             ...renderExample(),
//             DSTextView(text: "可点击", styles: super.textStyles),
//             ...renderExample(touchable: true),
//           ],
//         ),
//       ),
//     );
//   }
//
//   ///
//   List<Widget> renderExample({bool touchable = false}) {
//     return [
//       DSTextView(text: "1层", styles: super.textStyles),
//       DSRow(
//         onPress: touchable ? () {} : null,
//         onLongPress: touchable ? () {} : null,
//         styles: super.rowStyles,
//         children: [DSTextView(text: "row", styles: super.textStyles)],
//       ),
//       DSTextView(text: "2层", styles: super.textStyles),
//       DSRow(
//         onPress: touchable ? () {} : null,
//         onLongPress: touchable ? () {} : null,
//         styles: super.rowStyles,
//         children: [
//           DSCol(
//             onPress: touchable ? () {} : null,
//             onLongPress: touchable ? () {} : null,
//             styles: super.colStyles,
//             children: [DSTextView(text: "f: 1", styles: super.textStyles)],
//           ),
//           DSCol(
//             onPress: touchable ? () {} : null,
//             onLongPress: touchable ? () {} : null,
//             styles: super.colStyles,
//             children: [DSTextView(text: "f: 1", styles: super.textStyles)],
//           )
//         ],
//       ),
//       DSRow(
//         onPress: touchable ? () {} : null,
//         onLongPress: touchable ? () {} : null,
//         styles: super.rowStyles,
//         children: [
//           DSCol(
//             flex: 0,
//             onPress: touchable ? () {} : null,
//             onLongPress: touchable ? () {} : null,
//             styles: super.colStyles.copyWith(
//                   width: 100,
//                   backgroundColor: Colors.green,
//                 ),
//             children: [
//               DSTextView(text: "f: 0,w: 100", styles: super.textStyles)
//             ],
//           ),
//           DSCol(
//             onPress: touchable ? () {} : null,
//             onLongPress: touchable ? () {} : null,
//             styles: super.colStyles,
//             children: [DSTextView(text: "f: 1", styles: super.textStyles)],
//           )
//         ],
//       ),
//       DSRow(
//         onPress: touchable ? () {} : null,
//         onLongPress: touchable ? () {} : null,
//         styles: super.rowStyles,
//         children: [
//           DSCol(
//             flex: 0,
//             onPress: touchable ? () {} : null,
//             onLongPress: touchable ? () {} : null,
//             styles: super.colStyles.copyWith(
//                   backgroundColor: Colors.green,
//                 ),
//             children: [DSTextView(text: "f: 0", styles: super.textStyles)],
//           ),
//           DSCol(
//             flex: 0,
//             onPress: touchable ? () {} : null,
//             onLongPress: touchable ? () {} : null,
//             styles: super.colStyles,
//             children: [DSTextView(text: "f: 0", styles: super.textStyles)],
//           )
//         ],
//       ),
//       DSTextView(text: "3层", styles: super.textStyles),
//       DSRow(
//         onPress: touchable ? () {} : null,
//         onLongPress: touchable ? () {} : null,
//         styles: super.rowStyles,
//         children: [
//           DSCol(
//             onPress: touchable ? () {} : null,
//             onLongPress: touchable ? () {} : null,
//             styles: super.colStyles,
//             children: [
//               DSRow(
//                 onPress: touchable ? () {} : null,
//                 onLongPress: touchable ? () {} : null,
//                 styles: super.row2Styles,
//                 children: [
//                   DSCol(
//                     flex: 0,
//                     onPress: touchable ? () {} : null,
//                     onLongPress: touchable ? () {} : null,
//                     styles: super.colStyles.copyWith(
//                           backgroundColor: Colors.red,
//                         ),
//                     children: [
//                       DSTextView(text: "f: 0", styles: super.textStyles)
//                     ],
//                   ),
//                   DSCol(
//                     styles: super.colStyles,
//                     children: [
//                       DSTextView(text: "f: 1", styles: super.textStyles)
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           DSCol(
//             onPress: touchable ? () {} : null,
//             onLongPress: touchable ? () {} : null,
//             styles: super.colStyles,
//             children: [
//               DSRow(
//                 onPress: touchable ? () {} : null,
//                 onLongPress: touchable ? () {} : null,
//                 styles: super.row2Styles,
//                 children: [
//                   DSCol(
//                     flex: 0,
//                     onPress: touchable ? () {} : null,
//                     onLongPress: touchable ? () {} : null,
//                     styles: super.colStyles.copyWith(
//                           width: 100,
//                           backgroundColor: Colors.red,
//                         ),
//                     children: [
//                       DSTextView(text: "f: 0,w: 100", styles: super.textStyles)
//                     ],
//                   ),
//                   DSCol(
//                     onPress: touchable ? () {} : null,
//                     onLongPress: touchable ? () {} : null,
//                     styles: super.colStyles,
//                     children: [
//                       DSTextView(text: "f: 1", styles: super.textStyles)
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     ];
//   }
// }
