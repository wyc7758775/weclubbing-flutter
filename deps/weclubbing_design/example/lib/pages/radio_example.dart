// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/icon/icon.dart';
// import 'package:weclubbing/design_widgets/icon/icons.dart';
// import 'package:weclubbing/design_widgets/radio/radio.dart';
// import 'package:weclubbing/design_widgets/radio/radio_group.dart';
// import 'package:weclubbing/design_widgets/radio/radio_group_styles.dart';
// import 'package:weclubbing/design_widgets/text_view/text_view.dart';
// import 'package:weclubbing/design_widgets/text_view/text_view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view.dart';
// import 'package:weclubbing/design_widgets/view/view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view_styles_types.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///Radio示例样式
// mixin RadioExampleStyles {
//   ///标题容器样式
//   DSViewStyles get titleContainerStyle => DSViewStyles(
//         height: 50,
//         flexDirection: DSViewStylesFlexDirection.row,
//         alignItems: DSViewStylesAlignItems.center,
//       );
//
//   ///标题文字样式
//   DSTextViewStyles get titleStyle => DSTextViewStyles(color: Color(0xff999999));
// }
//
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetRadioExample)
//
// ///单选框示例
// class RadioExample extends GetView<dynamic> with RadioExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'radio 单选框',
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
//             DSRadioGroup(
//               optionList: ["单选框1", "单选框2"],
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "水平排列",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSRadioGroup(
//               direction: DSRadioGroupDirection.horizontal,
//               optionList: ["单选框1", "单选框2"],
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "禁用状态",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSRadioGroup(
//               direction: DSRadioGroupDirection.horizontal,
//               disabled: false,
//               optionList: ["单选框1", "单选框2"],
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
//             DSRadioGroup(
//               shape: DSRadioShape.square,
//               optionList: ["单选框1", "单选框2"],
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
//             DSRadioGroup(
//               styles: DSRadioGroupStyles(),
//               optionList: ["单选框1", "单选框2"],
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
//             DSRadioGroup(
//               styles: DSRadioGroupStyles(),
//               optionList: ["单选框1", "单选框2"],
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
//             DSRadioGroup(
//               checkedIcon: const DSIcon(
//                 DSIcons.smileComment,
//                 size: 20,
//               ),
//               normalIcon: const DSIcon(
//                 DSIcons.medalO,
//                 size: 20,
//               ),
//               optionList: ["单选框1", "单选框2"],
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
//             DSRadioGroup(
//               labelDisabled: false,
//               optionList: ["单选框1", "单选框2"],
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
//             DSRadioGroup(
//               colNum: 3,
//               optionList: ["单选框1", "单选框2", "单选框3", "单选框4", "单选框5", "单选框6"],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
