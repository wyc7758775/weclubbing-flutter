// import 'package:flutter/material.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/dialog/dialog.dart';
// import 'package:weclubbing/design_widgets/dialog/dialog_styles.dart';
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
// mixin DialogExampleStyles {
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
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetDailogExample)
// class StepsExample extends GetView<dynamic> with DialogExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     Row();
//     return Scaffold(
//       appBar: AppBar(
//         title: const DSTextView(
//           text: "dialog 弹出框",
//         ),
//       ),
//       body: Container(
//         padding: EdgeInsets.all(20),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               DSCellGroup(
//                 title: '基础用法',
//                 styles:
//                     DSCellGroupStyles(containerStyles: DSViewStyles(margin: 0)),
//                 children: [
//                   DSCell(
//                     title: '提示弹框',
//                     arrowDirection: CellArrowDirection.right,
//                     onPress: () async {
//                       DSDialog.showMessage(
//                           message: "代码是写出来给人看的，附带能在机器上运行",
//                           title: "标题",
//                           styles: DSDialogStyles());
//                     },
//                   ),
//                   DSCell(
//                     title: '提示弹框（无标题）',
//                     arrowDirection: CellArrowDirection.right,
//                     onPress: () async {
//                       DSDialog.showMessage(message: "代码是写出来给人看的，附带能在机器上运行");
//                     },
//                   ),
//                   DSCell(
//                     title: '确认弹框',
//                     arrowDirection: CellArrowDirection.right,
//                     onPress: () async {
//                       DSDialog.showConfirm(
//                           message: "代码是写出来给人看的，附带能在机器上运行", title: "标题");
//                     },
//                   ),
//                 ],
//               ),
//               DSCellGroup(
//                 title: '圆角按钮样式',
//                 styles:
//                     DSCellGroupStyles(containerStyles: DSViewStyles(margin: 0)),
//                 children: [
//                   DSCell(
//                     title: '提示弹框',
//                     arrowDirection: CellArrowDirection.right,
//                     onPress: () async {
//                       DSDialog.showMessage(
//                         message: "代码是写出来给人看的，附带能在机器上运行",
//                         title: "标题",
//                         confirmWidget: DSView(
//                           styles: DSViewStyles(
//                               width: 120,
//                               height: 30,
//                               borderRadius: 15,
//                               justifyContent: DSViewStylesJustifyContent.center,
//                               alignItems: DSViewStylesAlignItems.center,
//                               backgroundColor: Colors.red),
//                           children: [
//                             DSTextView(
//                               text: "确认",
//                               styles: DSTextViewStyles(color: Colors.white),
//                             )
//                           ],
//                         ),
//                         styles: DSDialogStyles(
//                             confirmStyles:
//                                 DSTextViewStyles(color: Colors.white)),
//                       );
//                     },
//                   ),
//                   DSCell(
//                     title: '提示弹框（无标题）',
//                     arrowDirection: CellArrowDirection.right,
//                     onPress: () async {
//                       DSDialog.showMessage(
//                         message: "代码是写出来给人看的，附带能在机器上运行",
//                         confirmWidget: DSView(
//                           styles: DSViewStyles(
//                               width: 120,
//                               height: 30,
//                               borderRadius: 15,
//                               justifyContent: DSViewStylesJustifyContent.center,
//                               alignItems: DSViewStylesAlignItems.center,
//                               backgroundColor: Colors.red),
//                           children: [
//                             DSTextView(
//                               text: "确认",
//                               styles: DSTextViewStyles(color: Colors.white),
//                             )
//                           ],
//                         ),
//                         styles: DSDialogStyles(
//                             confirmStyles:
//                                 DSTextViewStyles(color: Colors.white)),
//                       );
//                     },
//                   ),
//                 ],
//               ),
//               DSCellGroup(
//                 title: '异步关闭',
//                 styles:
//                     DSCellGroupStyles(containerStyles: DSViewStyles(margin: 0)),
//                 children: [
//                   DSCell(
//                     title: '异步关闭',
//                     arrowDirection: CellArrowDirection.right,
//                     onPress: () async {
//                       DSDialog.showConfirm(
//                           message: "代码是写出来给人看的，附带能在机器上运行",
//                           confirm: () {
//                             Future.delayed(const Duration(seconds: 2), () {
//                               DSDialog.dismiss();
//                             });
//                           });
//                     },
//                   ),
//                 ],
//               ),
//               DSCellGroup(
//                 title: '组件调用',
//                 styles:
//                     DSCellGroupStyles(containerStyles: DSViewStyles(margin: 0)),
//                 children: [
//                   DSCell(
//                     title: '组件调用',
//                     arrowDirection: CellArrowDirection.right,
//                     onPress: () async {
//                       DSDialog.showView(
//                           child: DSView(
//                             styles: DSViewStyles(
//                                 width: 200,
//                                 height: 150,
//                                 backgroundColor: Colors.red,
//                                 marginTop: 20),
//                           ),
//                           confirm: () {
//                             Future.delayed(const Duration(seconds: 2), () {
//                               DSDialog.dismiss();
//                             });
//                           });
//                     },
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
