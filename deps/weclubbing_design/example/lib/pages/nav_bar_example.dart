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
// mixin NavBarExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
// }
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetNavBarExample)
// class NavBarExample extends GetView<dynamic> with NavBarExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'NavBar 导航栏NavBar',
//         leftArrow: true,
//         rightText: "按钮",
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
//         border: false,
//         title: '基础用法',
//         children: [
//           DSNavBar(
//             title: 'NavBar 导航栏',
//             leftArrow: true,
//             leftText: "返回",
//             rightText: "按钮",
//             onPressLeft: () {},
//           ),
//         ],
//       ),
//       DSCellGroup(
//         border: false,
//         title: '自定义右侧',
//         children: [
//           DSNavBar(
//             title: 'NavBar 导航栏',
//             leftArrow: true,
//             leftText: "返回",
//             rightWidget: const DSIcon(
//               DSIcons.search,
//               color: Colors.blue,
//             ),
//             onPressLeft: () {},
//           ),
//         ],
//       ),
//       DSCellGroup(
//         border: false,
//         title: '自定义左侧',
//         children: [
//           DSNavBar(
//             title: 'NavBar 导航栏',
//             leftArrow: true,
//             leftText: "返回",
//             rightText: '按钮',
//             leftWidget: const DSIcon(
//               DSIcons.add,
//               color: Colors.red,
//             ),
//             onPressLeft: () {},
//           ),
//         ],
//       ),
//     ];
//   }
// }
