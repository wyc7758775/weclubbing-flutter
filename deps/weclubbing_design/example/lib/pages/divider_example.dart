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
// mixin DividerExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
//
//   ///
//   DSViewStyles get rowStyles => DSViewStyles(
//         height: 100,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//       );
//
//   ///
//   DSViewStyles get colStyles => DSViewStyles(
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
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
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetDividerExample)
// class DividerExample extends GetView<dynamic> with DividerExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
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
//       DSTextView(text: "基础用法", styles: super.textStyles),
//       DSRow(styles: super.rowStyles, children: [
//         DSCol(
//           styles: super.colStyles,
//           children: const [
//             DSDivider(),
//           ],
//         ),
//       ]),
//       DSTextView(text: "展示文本", styles: super.textStyles),
//       DSRow(styles: super.rowStyles, children: [
//         DSCol(
//           styles: super.colStyles,
//           children: const [
//             DSDivider(text: '文本'),
//           ],
//         ),
//       ]),
//       DSTextView(text: "内容位置", styles: super.textStyles),
//       DSRow(styles: super.rowStyles, children: [
//         DSCol(
//           styles: super.colStyles,
//           children: const [
//             DSDivider(text: '文本', contentPosition: DSDividerContentTypes.left),
//             DSDivider(text: '文本', contentPosition: DSDividerContentTypes.right),
//           ],
//         ),
//       ]),
//       DSTextView(text: "虚线", styles: super.textStyles),
//       DSRow(styles: super.rowStyles, children: [
//         DSCol(
//           styles: super.colStyles,
//           children: const [
//             DSDivider(
//               text: '虚线',
//               // dashed:true ,      //等待原生支持
//             ),
//           ],
//         ),
//       ]),
//       DSTextView(text: "自定义样式", styles: super.textStyles),
//       DSRow(styles: super.rowStyles, children: [
//         DSCol(
//           styles: super.colStyles,
//           children: const [
//             DSDivider(
//               text: '文本',
//               borderColor: Colors.blue,
//               textColor: Colors.blue,
//             ),
//           ],
//         ),
//       ]),
//     ];
//   }
// }
