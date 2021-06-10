// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///cascaded 示例样式
// mixin CascadedExampleStyles {
//   ///标题容器样式
//   DSViewStyles get titleContainerStyle => DSViewStyles(
//         height: 50,
//         flexDirection: DSViewStylesFlexDirection.row,
//         alignItems: DSViewStylesAlignItems.center,
//       );
//
//   ///居中行样式
//   DSViewStyles get rowStyle => DSViewStyles(
//       display: DSViewStylesDisplay.flex,
//       flexDirection: DSViewStylesFlexDirection.row);
//
//   ///标题样式
//   DSTextViewStyles get titleStyle =>
//       DSTextViewStyles(color: const Color(0xff999999));
// }
//
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetCascadedExample)
//
// ///cascaded 级联选择示例
// class CascadedExample extends GetView<dynamic> with CascadedExampleStyles {
//   List<int> values = [0, 0, 1];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: const DSNavBar(
//           title: 'cascaded 级联',
//           leftArrow: true,
//           safeAreaInsetTop: true,
//         ),
//         body: Container(
//           padding: const EdgeInsets.all(15),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               DSCellGroup(
//                 title: '基础用法',
//                 styles: DSCellGroupStyles(
//                     containerStyles:
//                         DSViewStyles(margin: 0, backgroundColor: Colors.white)),
//                 children: [
//                   DSCell(
//                     title: '地区',
//                     value: '请选择',
//                     arrowDirection: CellArrowDirection.right,
//                     onPress: () {
//                       _cellClick(0);
//                     },
//                   ),
//                 ],
//               ),
//               DSCellGroup(
//                 title: '自定义颜色',
//                 styles: DSCellGroupStyles(
//                     containerStyles:
//                         DSViewStyles(margin: 0, backgroundColor: Colors.white)),
//                 children: [
//                   DSCell(
//                     title: '地区',
//                     value: '请选择',
//                     arrowDirection: CellArrowDirection.right,
//                     onPress: () {
//                       _cellClick(1);
//                     },
//                   ),
//                 ],
//               ),
//               DSCellGroup(
//                 title: '异步加载选项',
//                 styles: DSCellGroupStyles(
//                     containerStyles:
//                         DSViewStyles(margin: 0, backgroundColor: Colors.white)),
//                 children: [
//                   DSCell(
//                     title: '地区',
//                     value: '请选择',
//                     arrowDirection: CellArrowDirection.right,
//                     onPress: () {
//                       _cellClick(2);
//                     },
//                   ),
//                 ],
//               ),
//               DSCellGroup(
//                 title: '自定义字段名',
//                 styles: DSCellGroupStyles(
//                     containerStyles:
//                         DSViewStyles(margin: 0, backgroundColor: Colors.white)),
//                 children: [
//                   DSCell(
//                     title: '地区',
//                     value: '请选择',
//                     arrowDirection: CellArrowDirection.right,
//                     onPress: () {
//                       _cellClick(3);
//                     },
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ));
//   }
//
//   void _cellClick(int tag) {
//     switch (tag) {
//       case 0:
//         DSCascaded.show(
//           title: "请选择",
//           placeholder: "请选择地区",
//           options: [
//             DSCascadedOption(name: "选项1", placeholder: "提示1", items: [
//               DSCascadedOption(name: "选项1-1", placeholder: "提示1-1", items: [
//                 DSCascadedOption(
//                   name: "选项1-1-1",
//                   placeholder: "提示1-1-1",
//                 ),
//                 DSCascadedOption(
//                   name: "选项1-1-2",
//                   placeholder: "提示1-1-2",
//                 ),
//                 DSCascadedOption(
//                   name: "选项1-1-3",
//                   placeholder: "提示1-1-3",
//                 ),
//                 DSCascadedOption(
//                   name: "选项1-1-4",
//                   placeholder: "提示1-1-4",
//                 ),
//               ]),
//               DSCascadedOption(
//                 name: "选项1-2",
//                 placeholder: "提示1-2",
//               ),
//               DSCascadedOption(
//                 name: "选项1-3",
//                 placeholder: "提示1-3",
//               ),
//               DSCascadedOption(
//                 name: "选项1-4",
//                 placeholder: "提示1-4",
//               ),
//             ]),
//             DSCascadedOption(
//               name: "选项2",
//               placeholder: "提示2",
//             ),
//             DSCascadedOption(
//               name: "选项3",
//               placeholder: "提示3",
//             ),
//           ],
//         );
//         break;
//       case 1:
//         DSCascaded.show(
//           title: "请选择",
//           placeholder: "请选择地区",
//           isAsync: true,
//           change: (
//               {List<int>? values,
//               Function(List<DSCascadedOption>)? optionGetter}) {
//             if (optionGetter != null) {
//               getNewData(optionGetter);
//             }
//           },
//           options: [
//             DSCascadedOption(
//               name: "选项1",
//               placeholder: "提示1",
//             ),
//             DSCascadedOption(
//               name: "选项2",
//               placeholder: "提示2",
//             ),
//             DSCascadedOption(
//               name: "选项3",
//               placeholder: "提示3",
//             ),
//           ],
//         );
//         break;
//       case 2:
//         DSCascaded.show(
//           values: values,
//           title: "请选择",
//           placeholder: "请选择地区",
//           options: [
//             DSCascadedOption(name: "选项1", placeholder: "提示1", items: [
//               DSCascadedOption(name: "选项1-1", placeholder: "提示1-1", items: [
//                 DSCascadedOption(
//                   name: "选项1-1-1",
//                   placeholder: "提示1-1-1",
//                 ),
//                 DSCascadedOption(
//                   name: "选项1-1-2",
//                   placeholder: "提示1-1-2",
//                 ),
//                 DSCascadedOption(
//                   name: "选项1-1-3",
//                   placeholder: "提示1-1-3",
//                 ),
//                 DSCascadedOption(
//                   name: "选项1-1-4",
//                   placeholder: "提示1-1-4",
//                 ),
//               ]),
//               DSCascadedOption(
//                 name: "选项1-2",
//                 placeholder: "提示1-2",
//               ),
//               DSCascadedOption(
//                 name: "选项1-3",
//                 placeholder: "提示1-3",
//               ),
//               DSCascadedOption(
//                 name: "选项1-4",
//                 placeholder: "提示1-4",
//               ),
//             ]),
//             DSCascadedOption(
//               name: "选项2",
//               placeholder: "提示2",
//             ),
//             DSCascadedOption(
//               name: "选项3",
//               placeholder: "提示3",
//             ),
//           ],
//         );
//         break;
//       case 3:
//         DSCascaded.show(
//           title: "请选择",
//           placeholder: "请选择地区",
//           options: [
//             DSCascadedOption(name: "选项1", placeholder: "提示1", items: [
//               DSCascadedOption(name: "选项1-1", placeholder: "提示1-1", items: [
//                 DSCascadedOption(
//                   name: "选项1-1-1",
//                   placeholder: "提示1-1-1",
//                 ),
//                 DSCascadedOption(
//                   name: "选项1-1-2",
//                   placeholder: "提示1-1-2",
//                 ),
//                 DSCascadedOption(
//                   name: "选项1-1-3",
//                   placeholder: "提示1-1-3",
//                 ),
//                 DSCascadedOption(
//                   name: "选项1-1-4",
//                   placeholder: "提示1-1-4",
//                 ),
//               ]),
//               DSCascadedOption(
//                 name: "选项1-2",
//                 placeholder: "提示1-2",
//               ),
//               DSCascadedOption(
//                 name: "选项1-3",
//                 placeholder: "提示1-3",
//               ),
//               DSCascadedOption(
//                 name: "选项1-4",
//                 placeholder: "提示1-4",
//               ),
//             ]),
//             DSCascadedOption(
//               name: "选项2",
//               placeholder: "提示2",
//             ),
//             DSCascadedOption(
//               name: "选项3",
//               placeholder: "提示3",
//             ),
//           ],
//         );
//         break;
//     }
//   }
//
//   void getNewData(Function optionGetter) async {
//     Future.delayed(const Duration(seconds: 2), () {
//       optionGetter([
//         DSCascadedOption(
//           name: "异步回调选项1",
//           placeholder: "异步回调提示1",
//         ),
//         DSCascadedOption(
//           name: "异步回调选项2",
//           placeholder: "异步回调提示2",
//         ),
//         DSCascadedOption(
//           name: "异步回调选项3",
//           placeholder: "异步回调提示3",
//         ),
//       ]);
//     });
//   }
// }
