// import 'package:flutter/material.dart';
// import 'package:weclubbing/design_widgets/action_sheet/action_sheet.dart';
// import 'package:weclubbing/design_widgets/action_sheet/action_sheet_model_styles.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/notify/notify.dart';
// import 'package:weclubbing/design_widgets/text_view/text_view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view_styles_types.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///slider示例样式
// mixin NotifyExampleStyles {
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
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetNotifyExample)
//
// ///slider
// class NotifyExample extends GetView<dynamic> with NotifyExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Notify 消息通知',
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
//                   title: "基础用法",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(0);
//                   },
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: "通知类型",
//               children: [
//                 DSCell(
//                   title: "主要通知",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(1);
//                   },
//                 ),
//                 DSCell(
//                   title: "成功通知",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(2);
//                   },
//                 ),
//                 DSCell(
//                   title: "危险通知",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(3);
//                   },
//                 ),
//                 DSCell(
//                   title: "警告通知",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(4);
//                   },
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: "自定义配置",
//               children: [
//                 DSCell(
//                   title: "自定义颜色",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(5);
//                   },
//                 ),
//                 DSCell(
//                   title: "自定义时长",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(6);
//                   },
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: "组件调用",
//               children: [
//                 DSCell(
//                   title: "组件调用",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(7);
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
//         DSNotify.show(message: "基础用法");
//         break;
//       case 1:
//         DSNotify.show(message: "主要通知", type: DSNotifyType.primary);
//         break;
//       case 2:
//         DSNotify.show(message: "成功通知", type: DSNotifyType.success);
//         break;
//       case 3:
//         DSNotify.show(message: "危险通知", type: DSNotifyType.danger);
//         break;
//       case 4:
//         DSNotify.show(message: "警告通知", type: DSNotifyType.warning);
//         break;
//       case 5:
//         DSNotify.show(message: "自定义颜色", color: Colors.pink);
//         break;
//       case 6:
//         DSNotify.show(message: "自定义时长", duration: 5000);
//         break;
//       case 7:
//         DSNotify.show(
//             styles: DSNotifyStyles(
//               labelStyles:
//                   const DSTextViewStyles(color: Colors.black, fontSize: 20),
//             ),
//             child: const DSView(
//               styles: DSViewStyles(
//                   width: 200,
//                   height: 50,
//                   backgroundColor: Colors.cyanAccent,
//                   justifyContent: DSViewStylesJustifyContent.center,
//                   alignItems: DSViewStylesAlignItems.center),
//               children: [
//                 DSIcon(DSIcons.music),
//                 DSTextView(
//                   text: "组件调用",
//                 )
//               ],
//             ));
//         break;
//     }
//   }
// }
