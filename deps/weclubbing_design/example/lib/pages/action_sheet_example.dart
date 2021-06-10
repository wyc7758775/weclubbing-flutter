// import 'package:flutter/material.dart';
// import 'package:weclubbing/design_widgets/action_sheet/action_sheet.dart';
// import 'package:weclubbing/design_widgets/action_sheet/action_sheet_model_styles.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/text_view/text_view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view_styles_types.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///slider示例样式
// mixin ActionSheetExampleStyles {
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
//     name: DesignWidgetExamplePageKeys.designWidgetActionSheetExample)
//
// ///slider
// class ActionSheetExample extends GetView<dynamic>
//     with ActionSheetExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'ActionSheet 动作面板',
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
//                 DSCell(
//                   title: "展示取消按钮",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(1);
//                   },
//                 ),
//                 DSCell(
//                   title: "展示描述信息",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(2);
//                   },
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: "选项状态",
//               children: [
//                 DSCell(
//                   title: "选项状态",
//                   arrowDirection: CellArrowDirection.right,
//                   onPress: () {
//                     _cellClick(3);
//                   },
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: "自定义面板",
//               children: [
//                 DSCell(
//                   title: "自定义面板",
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
//         DSActionSheet.show(
//           actions: [
//             DSActionModel(title: "选项A"),
//             DSActionModel(title: "选项B"),
//             DSActionModel(title: "选项C"),
//           ],
//         );
//         break;
//       case 1:
//         DSActionSheet.show(
//           cancelTitle: "取消",
//           actions: [
//             DSActionModel(title: "选项A"),
//             DSActionModel(title: "选项B"),
//             DSActionModel(title: "选项C"),
//           ],
//         );
//         break;
//       case 2:
//         DSActionSheet.show(
//           title: "标题",
//           cancelTitle: "取消",
//           actions: [
//             DSActionModel(title: "选项A", description: "副标题1"),
//             DSActionModel(title: "选项B", description: "副标题2"),
//             DSActionModel(title: "选项C", description: "副标题3"),
//             DSActionModel(title: "选项D", description: "副标题4"),
//             DSActionModel(title: "选项E", description: "副标题5"),
//           ],
//         );
//         break;
//       case 3:
//         DSActionSheet.show(
//           title: "标题",
//           cancelTitle: "取消",
//           styles: DSActionSheetStyles(
//             titleStyles: DSTextViewStyles(color: Colors.red),
//           ),
//           select: (index) {
//             DSToast.showmessage(index.toString());
//           },
//           actions: [
//             DSActionModel(
//                 title: "选项A",
//                 description: "副标题1",
//                 styles: DSActionSheetModelStyles(
//                     descriptionStyles: DSTextViewStyles(color: Colors.green))),
//             DSActionModel(
//                 title: "选项B",
//                 description: "副标题2",
//                 styles: DSActionSheetModelStyles(
//                     descriptionStyles: DSTextViewStyles(color: Colors.blue))),
//             DSActionModel(title: "选项C", description: "副标题3", disabled: false),
//           ],
//         );
//         break;
//       case 4:
//         DSActionSheet.show(
//             title: "标题",
//             closeable: true,
//             child: DSView(
//               styles: DSViewStyles(
//                   height: 300,
//                   width: MediaQuery.of(Get.context!).size.width,
//                   backgroundColor: Colors.red,
//                   justifyContent: DSViewStylesJustifyContent.center,
//                   alignItems: DSViewStylesAlignItems.center),
//               children: [const DSTextView(text: "内容")],
//             ));
//         break;
//     }
//   }
// }
