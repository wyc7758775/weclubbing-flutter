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
// mixin GridExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
// }
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetGridExample)
// class GridExample extends GetView<dynamic> with GridExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Grid 宫格',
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
//         children: [],
//       ),
//       DSGrid(
//         children: [
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '可点击',
//         children: [],
//       ),
//       DSGrid(
//         children: [
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//             onPress: handlePress,
//             onLongPress: handleLongPress,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//             onPress: handlePress,
//             onLongPress: handleLongPress,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//             onPress: handlePress,
//             onLongPress: handleLongPress,
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '自定义列数',
//         children: [],
//       ),
//       DSGrid(
//         columnNum: 3,
//         children: [
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '自定义列数',
//         children: [],
//       ),
//       DSGrid(
//         gutter: 10,
//         columnNum: 3,
//         children: [
//           DSGridItem(
//             renderChild: (double width, double height) {
//               return DSImage(
//                 "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg",
//                 styles: DSImageStyles(
//                   containerStyles: DSViewStyles(
//                     width: width,
//                     height: height,
//                   ),
//                 ),
//               );
//             },
//           ),
//           DSGridItem(
//             renderChild: (double width, double height) {
//               return DSImage(
//                 "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg",
//                 styles: DSImageStyles(
//                   containerStyles: DSViewStyles(
//                     width: width,
//                     height: height,
//                   ),
//                 ),
//               );
//             },
//           ),
//           DSGridItem(
//             renderChild: (double width, double height) {
//               return DSImage(
//                 "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg",
//                 styles: DSImageStyles(
//                   containerStyles: DSViewStyles(
//                     width: width,
//                     height: height,
//                   ),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '正方形格子',
//         children: [],
//       ),
//       DSGrid(
//         square: true,
//         children: [
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             badge: "Hot",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             dot: true,
//             icon: DSIcons.photoO,
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '格子间距',
//         children: [],
//       ),
//       DSGrid(
//         gutter: 10,
//         children: [
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             badge: "Hot",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             text: "文字",
//             dot: true,
//             icon: DSIcons.photoO,
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '内容横排',
//         children: [],
//       ),
//       DSGrid(
//         columnNum: 2,
//         children: [
//           DSGridItem(
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//           DSGridItem(
//             direction: DSGridItemDirection.horizontal,
//             text: "文字",
//             icon: DSIcons.photoO,
//           ),
//         ],
//       ),
//     ];
//   }
//
//   /// 点击
//   void handlePress() {}
//
//   /// 长按
//   void handleLongPress() {}
// }
