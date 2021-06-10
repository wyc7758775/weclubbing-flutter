// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing/design_widgets/checkbox/checkbox.dart';
// import 'package:weclubbing/design_widgets/checkbox/checkbox_group.dart';
// import 'package:weclubbing/design_widgets/checkbox/checkbox_group_styles.dart';
// import 'package:weclubbing/design_widgets/checkbox/checkbox_group_theme.dart';
// import 'package:weclubbing/design_widgets/checkbox/checkbox_styles.dart';
// import 'package:weclubbing/design_widgets/checkbox/checkbox_theme.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/toast/toast.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///Checkbox示例样式
// mixin CheckboxExampleStyles {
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
//   DSTextViewStyles get titleStyle => DSTextViewStyles(color: Color(0xff999999));
// }
//
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetCheckboxExample)
//
// ///复选框
// class ToastExample extends GetView<dynamic> with CheckboxExampleStyles {
//   GlobalKey<DSCheckboxGroupState> _checkboxGroupKye = GlobalKey();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
// //      appBar: AppBar(),
//       appBar: const DSNavBar(
//         title: 'CheckBox 复选框',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "基础用法",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSCheckbox(
//               text: "复选框",
//               checkboxDirection: DSCheckboxDirection.left,
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "禁用状态",
//                   styles: DSTextViewStyles(color: Color(0xff999999)),
//                 )
//               ],
//             ),
//             DSCheckbox(
//               disable: false,
//               text: "复选框",
//             ),
//             DSCheckbox(
//               check: true,
//               disable: false,
//               text: "复选框",
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义形状",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSCheckbox(
//               check: true,
//               shape: DSCheckboxShape.square,
//               text: "自定义形状",
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义颜色",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSCheckbox(
//               check: true,
//               text: "自定义颜色",
//               styles: DSCheckboxStyles(),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义大小",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSCheckbox(
//               check: true,
//               text: "自定义大小",
//               styles: DSCheckboxStyles(),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义图标",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSCheckbox(
//               check: true,
//               text: "自定义图标",
//               styles: DSCheckboxStyles(),
//               checkedIcon: DSIcon(
//                 DSIcons.balancePay,
//                 size: 20,
//               ),
//               normalIcon: DSIcon(
//                 DSIcons.friends,
//                 size: 20,
//               ),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "禁用文本点击",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSCheckbox(
//               check: true,
//               text: "复选框",
//               labelDisabled: false,
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "复选框组",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSCheckboxGroup(
//               styles: DSCheckboxGroupStyles(),
//               direction: DSCheckboxGroupDirection.horizontal,
//               children: [
//                 DSCheckbox(
//                   check: true,
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   check: true,
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   check: true,
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   check: true,
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   check: true,
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   check: true,
//                   text: "复选框",
//                 ),
//               ],
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "复选框组",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSCheckboxGroup(
//               max: 3,
//               styles: DSCheckboxGroupStyles(),
//               direction: DSCheckboxGroupDirection.vertical,
//               children: [
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//               ],
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "全选与反选",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSCheckboxGroup(
//               key: _checkboxGroupKye,
//               styles: DSCheckboxGroupStyles(),
//               direction: DSCheckboxGroupDirection.horizontal,
//               children: [
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//               ],
//             ),
//             DSView(
//               styles: rowStyle,
//               children: [
//                 DSTouchable(
//                   onPress: () {
//                     _checkboxGroupKye.currentState?.selectAll();
//                   },
//                   child: DSView(
//                     styles: DSViewStyles(
//                         width: 60,
//                         height: 50,
//                         backgroundColor: Colors.blue,
//                         borderRadius: 3,
//                         justifyContent: DSViewStylesJustifyContent.center,
//                         display: DSViewStylesDisplay.flex,
//                         alignItems: DSViewStylesAlignItems.center),
//                     children: [
//                       DSTextView(
//                         text: "全选",
//                         styles: DSTextViewStyles(color: Colors.white),
//                       )
//                     ],
//                   ),
//                 ),
//                 DSTouchable(
//                   onPress: () {
//                     _checkboxGroupKye.currentState?.selectInvert();
//                   },
//                   child: DSView(
//                     styles: DSViewStyles(
//                         width: 60,
//                         height: 50,
//                         backgroundColor: Colors.blue,
//                         borderRadius: 3,
//                         justifyContent: DSViewStylesJustifyContent.center,
//                         display: DSViewStylesDisplay.flex,
//                         alignItems: DSViewStylesAlignItems.center,
//                         marginLeft: 10),
//                     children: [
//                       DSTextView(
//                         text: "反选",
//                         styles: DSTextViewStyles(color: Colors.white),
//                       )
//                     ],
//                   ),
//                 )
//               ],
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "横向固定数量",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSCheckboxGroup(
//               styles: DSCheckboxGroupStyles(),
//               colNum: 3,
//               direction: DSCheckboxGroupDirection.horizontal,
//               children: [
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//                 DSCheckbox(
//                   text: "复选框",
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
