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
// mixin BadgeExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
//
//   ///
//   DSViewStyles get rowStyles => DSViewStyles(
//         paddingHorizontal: 20,
//       );
//
//   ///
//   DSViewStyles get childStyles => DSViewStyles(
//         width: 40,
//         height: 40,
//         // marginRight: 20,
//         backgroundColor: Colors.grey[300],
//       );
// }
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetBadgeExample)
// class BadgeExample extends GetView<dynamic> with BadgeExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Badge 徽标',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         child: DSView(
//           styles: super.containerStyles,
//           children: [
//             const DSCellGroup(title: '基础用法'),
//             DSRow(
//               styles: super.rowStyles,
//               children: [
//                 DSCol(children: [
//                   DSBadge(
//                     count: 5,
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     count: 10,
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     content: 'Hot',
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     dot: true,
//                     child: renderChild(),
//                   ),
//                 ]),
//               ],
//             ),
//             const DSCellGroup(title: '方向'),
//             DSRow(
//               styles: super.rowStyles,
//               children: [
//                 DSCol(children: [
//                   DSBadge(
//                     position: DSBadgePosition.topLeft,
//                     count: 5,
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     count: 10,
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     position: DSBadgePosition.bottomLeft,
//                     content: 'Hot',
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     position: DSBadgePosition.bottomRight,
//                     dot: true,
//                     child: renderChild(),
//                   ),
//                 ]),
//               ],
//             ),
//             const DSCellGroup(title: '方向、距离'),
//             DSRow(
//               styles: super.rowStyles,
//               children: [
//                 DSCol(children: [
//                   DSBadge(
//                     position: DSBadgePosition.topLeft,
//                     distance: DSBadgeDistance.absolute,
//                     count: 5,
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     distance: DSBadgeDistance.absolute,
//                     count: 10,
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     position: DSBadgePosition.bottomLeft,
//                     distance: DSBadgeDistance.absolute,
//                     content: 'Hot',
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     position: DSBadgePosition.bottomRight,
//                     distance: DSBadgeDistance.absolute,
//                     dot: true,
//                     child: renderChild(),
//                   ),
//                 ]),
//               ],
//             ),
//             const DSCellGroup(title: '最大值'),
//             DSRow(
//               styles: super.rowStyles,
//               children: [
//                 DSCol(children: [
//                   DSBadge(
//                     count: 100,
//                     maxCount: 9,
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     count: 100,
//                     maxCount: 20,
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     count: 100,
//                     maxCount: 99,
//                     child: renderChild(),
//                   ),
//                 ]),
//               ],
//             ),
//             const DSCellGroup(title: '自定义颜色'),
//             DSRow(
//               styles: super.rowStyles,
//               children: [
//                 DSCol(children: [
//                   DSBadge(
//                     count: 5,
//                     color: Colors.blue,
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     count: 10,
//                     color: Colors.blue,
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     dot: true,
//                     color: Colors.blue,
//                     child: renderChild(),
//                   ),
//                 ]),
//               ],
//             ),
//             const DSCellGroup(title: '自定义图标'),
//             DSRow(
//               styles: super.rowStyles,
//               children: [
//                 DSCol(children: [
//                   DSBadge(
//                     contentWidget: const DSIcon(
//                       DSIcons.success,
//                       color: Colors.white,
//                     ),
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     contentWidget: const DSIcon(
//                       DSIcons.cross,
//                       color: Colors.white,
//                     ),
//                     child: renderChild(),
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     contentWidget: const DSIcon(
//                       DSIcons.down,
//                       color: Colors.white,
//                     ),
//                     child: renderChild(),
//                   ),
//                 ]),
//               ],
//             ),
//             const DSCellGroup(title: '独立展示'),
//             DSRow(
//               styles: super.rowStyles,
//               children: const [
//                 DSCol(children: [
//                   DSBadge(
//                     count: 20,
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     count: 100,
//                     maxCount: 99,
//                   ),
//                 ]),
//                 DSCol(children: [
//                   DSBadge(
//                     dot: true,
//                   ),
//                 ]),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   ///
//   Widget renderChild() {
//     return DSView(
//       styles: super.childStyles,
//     );
//   }
// }
