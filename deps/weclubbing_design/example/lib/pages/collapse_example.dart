// import 'package:flutter/material.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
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
// mixin DSCollapseExampleStyles {
//   ///标题容器样式
//   DSViewStyles get titleContainerStyle => DSViewStyles(
//         height: 50,
//         marginLeft: 20,
//         flexDirection: DSViewStylesFlexDirection.row,
//         alignItems: DSViewStylesAlignItems.center,
//       );
//
//   ///标题文字样式
//   DSTextViewStyles get titleStyle => DSTextViewStyles(color: Color(0xff999999));
// }
//
// @GetXRouteGetPage(
//     name: DesignWidgetExamplePageKeys.designWidgetDSCollapseExample)
// class DSCollapseExample extends GetView<dynamic> with DSCollapseExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'DSCollapse 折叠面板',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "基础用法",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSCollapse(
//               items: ["", "", "", ""].asMap().keys.map((i) {
//                 return DSCollapseItem(
//                     title: "标题$i",
//                     value: "值$i",
//                     subTitle: "副标题$i",
//                     valueDescribe: "值的描述$i",
//                     collapseView: i == 0
//                         ? DSView(
//                             styles: DSViewStyles(
//                                 backgroundColor: Colors.red,
//                                 height: 40,
//                                 width: 100),
//                           )
//                         : null,
//                     child: DSView(
//                       styles: DSViewStyles(
//                           height: 60,
//                           justifyContent: DSViewStylesJustifyContent.center,
//                           alignItems: DSViewStylesAlignItems.center),
//                       children: [
//                         const DSTextView(
//                           text: "代码是写出来给人看的，附带能在机器上运行",
//                         )
//                       ],
//                     ));
//               }).toList(),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "手风琴",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSCollapse(
//               accordion: true,
//               items: ["", "", "", ""].asMap().keys.map((i) {
//                 return DSCollapseItem(
//                     title: "标题$i",
//                     value: "值$i",
//                     subTitle: "副标题$i",
//                     valueDescribe: "值的描述$i",
//                     child: DSView(
//                       styles: DSViewStyles(
//                           height: 60.0 * i,
//                           justifyContent: DSViewStylesJustifyContent.center,
//                           alignItems: DSViewStylesAlignItems.center),
//                       children: [
//                         const DSTextView(
//                           text: "代码是写出来给人看的，附带能在机器上运行",
//                         )
//                       ],
//                     ));
//               }).toList(),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "禁用状态",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSCollapse(
//               items: ["", "", ""].asMap().keys.map((i) {
//                 return DSCollapseItem(
//                     disable: i > 0 ? false : true,
//                     show: i == 0 ? true : false,
//                     title: "标题$i",
//                     value: "值$i",
//                     subTitle: "副标题$i",
//                     valueDescribe: "值的描述$i",
//                     child: DSView(
//                       styles: DSViewStyles(
//                           height: 60.0 * i,
//                           justifyContent: DSViewStylesJustifyContent.center,
//                           alignItems: DSViewStylesAlignItems.center),
//                       children: [
//                         const DSTextView(
//                           text: "代码是写出来给人看的，附带能在机器上运行",
//                         )
//                       ],
//                     ));
//               }).toList(),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义标题内容",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSCollapse(
//               items: ["", ""].asMap().keys.map((i) {
//                 return DSCollapseItem(
//                     title: "标题$i",
//                     value: "值$i",
//                     subTitle: "副标题$i",
//                     valueDescribe: "值的描述$i",
//                     collapseView: i == 0
//                         ? DSView(
//                             styles: DSViewStyles(
//                               height: 50,
//                               display: DSViewStylesDisplay.flex,
//                               alignItems: DSViewStylesAlignItems.center,
//                             ),
//                             children: [
//                               DSTextView(
//                                 text: "标题1",
//                               ),
//                               DSIcon(
//                                 DSIcons.question,
//                                 color: Colors.blue,
//                               )
//                             ],
//                           )
//                         : DSView(
//                             styles: DSViewStyles(
//                                 height: 50,
//                                 display: DSViewStylesDisplay.flex,
//                                 alignItems: DSViewStylesAlignItems.center,
//                                 justifyContent:
//                                     DSViewStylesJustifyContent.spaceBetween),
//                             children: [
//                               DSView(
//                                 children: [
//                                   DSIcon(
//                                     DSIcons.question,
//                                     color: Colors.blue,
//                                     styles: DSViewStyles(marginRight: 5),
//                                   ),
//                                   DSTextView(
//                                     text: "标题1",
//                                   ),
//                                 ],
//                               ),
//                               DSTextView(
//                                 text: "内容",
//                               )
//                             ],
//                           ),
//                     child: DSView(
//                       styles: DSViewStyles(
//                           height: 60.0 * i,
//                           justifyContent: DSViewStylesJustifyContent.center,
//                           alignItems: DSViewStylesAlignItems.center),
//                       children: [
//                         const DSTextView(
//                           text: "代码是写出来给人看的，附带能在机器上运行",
//                         )
//                       ],
//                     ));
//               }).toList(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
