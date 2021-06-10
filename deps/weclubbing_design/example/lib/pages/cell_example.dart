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
// mixin CellExampleStyles {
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
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetCellExample)
// class CellExample extends GetView<dynamic> with CellExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Cell 单元格',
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
//   /// 自定义左侧组件
//   Widget titleWidgetDemo() {
//     return DSTextView(
//       text: '自定义左边组件',
//       styles: DSTextViewStyles(
//         color: Colors.red,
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
//             title: '单元格',
//             value: '内容',
//           ),
//           DSCell(
//             title: '单元格',
//             value: '内容',
//             label: '描述信息',
//           ),
//         ],
//       ),
//       DSCellGroup(
//         title: '展示图标',
//         children: [
//           DSCell(
//             leftIcon: Icons.ac_unit,
//             title: '单元格',
//             value: '内容',
//             label: '描述信息',
//           ),
//           DSCell(
//             leftIcon: DSIcons.locationO,
//             title: '单元格',
//             value: '内容',
//             label: '描述信息',
//           ),
//           DSCell(
//             leftIcon: DSIcons.locationO,
//             title: '单元格',
//             value: '内容',
//             label: '描述信息',
//             rightIcon: DSIcons.locationO,
//           ),
//         ],
//       ),
//       DSCellGroup(
//         title: '只设置 value',
//         children: [
//           DSCell(
//             value: '内容',
//           ),
//         ],
//       ),
//       DSCellGroup(
//         title: '展示箭头',
//         children: [
//           DSCell(
//             title: '单元格',
//             arrowDirection: CellArrowDirection.right,
//             onPress: () {},
//           ),
//           DSCell(
//             title: '单元格',
//             value: '内容',
//             arrowDirection: CellArrowDirection.right,
//             onPress: () {},
//           ),
//           DSCell(
//             title: '单元格',
//             value: '内容',
//             arrowDirection: CellArrowDirection.down,
//             onPress: () {},
//           ),
//         ],
//       ),
//       DSCellGroup(
//         title: '垂直居中',
//         children: [
//           DSCell(
//             title: '单元格',
//             value: '内容',
//             label: '描述信息',
//             center: true,
//           ),
//         ],
//       ),
//       DSCellGroup(
//         title: 'large',
//         children: [
//           DSCell(
//             size: CellSize.large,
//             title: '单元格',
//             value: '内容',
//             label: '描述信息',
//           ),
//         ],
//       ),
//       DSCellGroup(
//         title: '自定义左侧组件',
//         children: <Widget>[
//           DSCell(
//             titleWidget: titleWidgetDemo(),
//             value: '内容',
//           )
//         ],
//       )
//     ];
//   }
// }
