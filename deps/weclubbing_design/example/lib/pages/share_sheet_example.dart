// import 'package:flutter/material.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/share_sheet/share_sheet.dart';
// import 'package:weclubbing/design_widgets/text_view/text_view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view_styles_types.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///slider示例样式
// mixin ShareSheetExampleStyles {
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
// @GetXRouteGetPage(
//     name: DesignWidgetExamplePageKeys.designWidgetShareSheetExample)
//
// ///slider
// class ShareSheetExample extends GetView<dynamic> with ShareSheetExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'ShareSheet 分享面板',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             DSCellGroup(
//               title: "基础用法",
//               children: [
//                 DSCell(
//                   title: "显示分享面板",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(0);
//                   },
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: "展示多行选项",
//               children: [
//                 DSCell(
//                   title: "显示分享面板",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(1);
//                   },
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: "自定义图标",
//               children: [
//                 DSCell(
//                   title: "显示分享面板",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(2);
//                   },
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: "自定义组件",
//               children: [
//                 DSCell(
//                   title: "显示分享面板",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(3);
//                   },
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: "展示描述信息",
//               children: [
//                 DSCell(
//                   title: "显示分享面板",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(4);
//                   },
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   void _cellClick(int tag) {
//     switch (tag) {
//       case 0:
//         DSShareSheet.show(
//           isScroll: true,
//           options: [
//             DSShareModel(title: "选项A", iconData: DSIcons.wechat),
//             DSShareModel(title: "选项B", iconData: DSIcons.weappNav),
//             DSShareModel(title: "选项C", iconData: DSIcons.peerPay),
//             DSShareModel(title: "选项E", iconData: DSIcons.completed),
//             DSShareModel(title: "选项F", iconData: DSIcons.pauseCircle),
//           ],
//         );
//         break;
//       case 1:
//         DSShareSheet.show(
//           isScroll: true,
//           options: [
//             [
//               DSShareModel(title: "选项A", iconData: DSIcons.wechat),
//               DSShareModel(title: "选项B", iconData: DSIcons.weappNav),
//               DSShareModel(title: "选项C", iconData: DSIcons.peerPay),
//               DSShareModel(title: "选项E", iconData: DSIcons.completed),
//               DSShareModel(title: "选项F", iconData: DSIcons.pauseCircle),
//               DSShareModel(title: "选项A", iconData: DSIcons.wechat),
//               DSShareModel(title: "选项B", iconData: DSIcons.weappNav),
//               DSShareModel(title: "选项C", iconData: DSIcons.peerPay),
//               DSShareModel(title: "选项E", iconData: DSIcons.completed),
//               DSShareModel(title: "选项F", iconData: DSIcons.pauseCircle),
//             ],
//             [
//               DSShareModel(title: "选项A", iconData: DSIcons.wechat),
//               DSShareModel(title: "选项B", iconData: DSIcons.weappNav),
//               DSShareModel(title: "选项C", iconData: DSIcons.peerPay),
//             ]
//           ],
//         );
//         break;
//       case 2:
//         DSShareSheet.show(
//           isScroll: true,
//           options: [
//             DSShareModel(
//                 title: "选项A",
//                 icon: const DSIcon(
//                   DSIcons.birthdayCakeO,
//                   size: 48,
//                 )),
//             DSShareModel(
//                 title: "选项B",
//                 icon: const DSIcon(
//                   DSIcons.music,
//                   size: 48,
//                 )),
//             DSShareModel(
//                 title: "选项C",
//                 icon: const DSIcon(
//                   DSIcons.smileComment,
//                   size: 48,
//                 )),
//             DSShareModel(
//                 title: "选项E",
//                 icon: const DSIcon(
//                   DSIcons.bell,
//                   size: 48,
//                 )),
//             DSShareModel(
//                 title: "选项F",
//                 icon: const DSIcon(
//                   DSIcons.desktopO,
//                   size: 48,
//                 )),
//           ],
//         );
//         break;
//       case 3:
//         DSShareSheet.show(
//           isScroll: true,
//           options: [
//             DSShareModel(
//                 shareView: DSView(
//               styles: DSViewStyles(
//                 justifyContent: DSViewStylesJustifyContent.center,
//                 flexDirection: DSViewStylesFlexDirection.column,
//               ),
//               children: [
//                 const DSTextView(
//                   text: "啦啦啦德玛西亚",
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       width: 100, height: 50, backgroundColor: Colors.red),
//                 )
//               ],
//             )),
//             DSShareModel(
//                 shareView: DSView(
//               styles: DSViewStyles(
//                 justifyContent: DSViewStylesJustifyContent.center,
//                 flexDirection: DSViewStylesFlexDirection.column,
//               ),
//               children: [
//                 const DSTextView(
//                   text: "啦啦啦德玛西亚",
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       width: 100, height: 50, backgroundColor: Colors.orange),
//                 )
//               ],
//             )),
//             DSShareModel(
//                 shareView: DSView(
//               styles: DSViewStyles(
//                 justifyContent: DSViewStylesJustifyContent.center,
//                 flexDirection: DSViewStylesFlexDirection.column,
//               ),
//               children: [
//                 const DSTextView(
//                   text: "啦啦啦剑圣斯巴达",
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       width: 100, height: 50, backgroundColor: Colors.yellow),
//                 )
//               ],
//             )),
//             DSShareModel(
//                 shareView: DSView(
//               styles: DSViewStyles(
//                 justifyContent: DSViewStylesJustifyContent.center,
//                 flexDirection: DSViewStylesFlexDirection.column,
//               ),
//               children: [
//                 const DSTextView(
//                   text: "啦啦啦蛮王空大",
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       width: 100, height: 50, backgroundColor: Colors.green),
//                 )
//               ],
//             )),
//             DSShareModel(
//                 shareView: DSView(
//               styles: DSViewStyles(
//                 justifyContent: DSViewStylesJustifyContent.center,
//                 flexDirection: DSViewStylesFlexDirection.column,
//               ),
//               children: [
//                 const DSTextView(
//                   text: "草丛才是真正的家",
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       width: 100, height: 50, backgroundColor: Colors.blue),
//                 )
//               ],
//             )),
//           ],
//         );
//         break;
//       case 4:
//         DSShareSheet.show(
//           isScroll: true,
//           description: "我是标题的描述",
//           options: [
//             DSShareModel(
//                 title: "选项A", iconData: DSIcons.wechat, description: "我是描述"),
//             DSShareModel(title: "选项B", iconData: DSIcons.weappNav),
//             DSShareModel(
//                 title: "选项C", iconData: DSIcons.peerPay, description: "我是描述"),
//             DSShareModel(title: "选项E", iconData: DSIcons.completed),
//             DSShareModel(
//                 title: "选项F",
//                 iconData: DSIcons.pauseCircle,
//                 description: "我是描述"),
//           ],
//         );
//         break;
//     }
//   }
// }
