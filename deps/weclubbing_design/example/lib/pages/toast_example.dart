// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing/design_widgets/cell/cell.dart';
// import 'package:weclubbing/design_widgets/cell/cell_group.dart';
// import 'package:weclubbing/design_widgets/cell/cell_group_styles.dart';
// import 'package:weclubbing/design_widgets/cell/cell_types.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/toast/toast.dart';
// import 'package:weclubbing/design_widgets/toast/toast_styles.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetToastExample)
//
// ///toast轻提示示例
// class ToastExample extends GetView<dynamic> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'toast 轻提示',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             DSCellGroup(
//               title: '基础用法',
//               styles: DSCellGroupStyles(
//                   containerStyles:
//                       DSViewStyles(margin: 0, backgroundColor: Colors.white)),
//               children: [
//                 DSCell(
//                   title: '文字提示',
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () async {
//                     DSToast.showmessage("这是Toast!");
//                   },
//                 ),
//                 DSCell(
//                   title: '加载提示',
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     DSToast.showLoading(message: "请稍后...");
//                   },
//                 ),
//                 DSCell(
//                   title: '成功提示',
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     DSToast.showSuccess(
//                         message: "成功文案",
//                         through: false,
//                         styles: DSToastStyles(
//                             labelStyles: DSTextViewStyles(
//                                 fontSize: 20, color: Colors.yellow)));
//                   },
//                 ),
//                 DSCell(
//                   title: '失败提示',
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     DSToast.showFail(message: "不行捏");
//                   },
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: '自定义图标',
//               styles: DSCellGroupStyles(
//                   containerStyles:
//                       DSViewStyles(margin: 0, backgroundColor: Colors.white)),
//               children: [
//                 DSCell(
//                   title: '自定义图标',
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () async {
//                     DSToast.showIcon(DSIcons.discount);
//                   },
//                 ),
//                 DSCell(
//                   title: '自定义图片',
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     DSToast.showImage(
//                         Image.network(
//                           "https://ss0.bdstatic.com/70cFvHSh_Q1YnxGkpoWK1HF6hhy/it/u=1992429427,333250571&fm=26&gp=0.jpg",
//                         ),
//                         message: "哈哈",
//                         duration: DSToastTime.long);
//                   },
//                 ),
//                 DSCell(
//                   title: '自定义加载图标',
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     DSToast.showWidget(
//                         Theme(
//                           data: ThemeData(
//                             cupertinoOverrideTheme: CupertinoThemeData(
//                               brightness: Brightness.dark,
//                             ),
//                           ),
//                           child: CupertinoActivityIndicator(
//                             radius: 30,
//                           ),
//                         ),
//                         message: "加载中...");
//                   },
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: '自定义位置',
//               styles: DSCellGroupStyles(
//                   containerStyles:
//                       DSViewStyles(margin: 0, backgroundColor: Colors.white)),
//               children: [
//                 DSCell(
//                   title: '顶部展示',
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () async {
//                     DSToast.showmessage("顶部", gravity: DSToastAlign.top);
//                   },
//                 ),
//                 DSCell(
//                   title: '底部展示',
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     DSToast.showmessage("底部", gravity: DSToastAlign.bottom);
//                   },
//                 ),
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
