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
// mixin SearchExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
// }
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetSearchExample)
// class SearchExample extends GetView<dynamic> with SearchExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Search 搜索',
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
//         title: '基础用法',
//         children: [
//           DSSearch(
//             value: "基础用法",
//             placeholder: "请输入搜索关键字",
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '事件监听',
//         children: [
//           DSSearch(
//             placeholder: "请输入搜索关键字",
//             showAction: true,
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '搜索框内容对齐',
//         children: [
//           DSSearch(
//             inputAlign: DSSearchInputAlign.center,
//             placeholder: "请输入搜索关键字",
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '错误',
//         children: [
//           DSSearch(
//             error: true,
//             showAction: true,
//             label: "地址",
//             rightIcon: DSIcons.search,
//             placeholder: "请输入搜索关键字",
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '只读搜索框',
//         children: [
//           DSSearch(
//             readonly: true,
//             placeholder: "请输入搜索关键字",
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '禁用搜索框',
//         children: [
//           DSSearch(
//             disabled: true,
//             placeholder: "请输入搜索关键字",
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '自定义背景颜色',
//         children: [
//           DSSearch(
//             shape: DSSearchShape.round,
//             background: Colors.green,
//             placeholder: "请输入搜索关键字",
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '自定义按钮',
//         children: [
//           DSSearch(
//             showAction: true,
//             label: "地址",
//             rightIcon: DSIcons.search,
//             placeholder: "请输入搜索关键字",
//           ),
//         ],
//       ),
//     ];
//   }
// }
