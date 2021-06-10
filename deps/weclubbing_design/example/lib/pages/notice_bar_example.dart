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
// mixin NoticeBarExampleStyles {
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
//     name: DesignWidgetExamplePageKeys.designWidgetNoticeBarExample)
// class NoticeBarExample extends GetView<dynamic> with NoticeBarExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'NoticeBar 通知栏',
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
//             DSNoticeBar(
//               speed: 3,
//               iconData: DSIcons.bullhornO,
//               direction: AxisDirection.left,
//               text: ["在代码阅读过程中人们说脏话的频率是衡量代码质量的唯一标准。"],
//               styles: DSNoticeBarStyles(
//                   containerStyles: DSViewStyles(
//                       backgroundColor: Colors.yellow[50],
//                       paddingHorizontal: 20)),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "滚动播放",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSNoticeBar(
//               scrollable: true,
//               speed: 1,
//               direction: AxisDirection.left,
//               text: ["技术是开发它的人的共同灵魂。"],
//               styles: DSNoticeBarStyles(
//                   containerStyles: DSViewStyles(
//                       backgroundColor: Colors.yellow[50],
//                       paddingHorizontal: 20)),
//             ),
//             DSNoticeBar(
//               scrollable: false,
//               wrapAble: false,
//               direction: AxisDirection.left,
//               text: ["在代码阅读过程中人们说脏话的频率是衡量代码质量的唯一标准。"],
//               styles: DSNoticeBarStyles(
//                   containerStyles: DSViewStyles(
//                       backgroundColor: Colors.yellow[50],
//                       paddingHorizontal: 20)),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "多行展示",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSNoticeBar(
//               scrollable: false,
//               wrapAble: true,
//               direction: AxisDirection.left,
//               text: ["在代码阅读过程中人们说脏话的频率是衡量代码质量的唯一标准。"],
//               styles: DSNoticeBarStyles(
//                   containerStyles: DSViewStyles(
//                       backgroundColor: Colors.yellow[50],
//                       paddingHorizontal: 20)),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "通知栏模式",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSNoticeBar(
//               model: DSNoticeBarModel.closeAble,
//               direction: AxisDirection.left,
//               text: ["在代码阅读过程中人们说脏话的频率是衡量代码质量的唯一标准。"],
//               styles: DSNoticeBarStyles(
//                   containerStyles: DSViewStyles(
//                       backgroundColor: Colors.yellow[50],
//                       paddingHorizontal: 20)),
//             ),
//             DSNoticeBar(
//               model: DSNoticeBarModel.link,
//               direction: AxisDirection.left,
//               text: ["技术是开发它的人的共同灵魂。"],
//               styles: DSNoticeBarStyles(
//                   containerStyles: DSViewStyles(
//                       backgroundColor: Colors.yellow[50],
//                       paddingHorizontal: 20)),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义样式",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSNoticeBar(
//               scrollable: false,
//               icon: DSIcon(
//                 DSIcons.peerPay,
//                 size: 20,
//                 color: Colors.blue,
//                 styles: DSViewStyles(marginRight: 10),
//               ),
//               direction: AxisDirection.left,
//               text: ["技术是开发它的人的共同灵魂。"],
//               styles: DSNoticeBarStyles(
//                 containerStyles: DSViewStyles(
//                   backgroundColor: Colors.blue[50],
//                   paddingHorizontal: 20,
//                   height: 80,
//                 ),
//                 labelStyles: DSTextViewStyles(color: Colors.blue),
//               ),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "垂直滚动",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSNoticeBar(
//               scrollable: false,
//               iconData: DSIcons.bullhornO,
//               direction: AxisDirection.up,
//               text: [
//                 "内容1",
//                 "内容2",
//                 "技术是开发它的人的共同灵魂。",
//                 "在代码阅读过程中人们说脏话的频率是衡量代码质量的唯一标准。"
//               ],
//               styles: DSNoticeBarStyles(
//                   containerStyles: DSViewStyles(
//                     backgroundColor: Colors.yellow[50],
//                     paddingHorizontal: 20,
//                   ),
//                   itemContainerStyles: DSViewStyles(
//                     height: 60,
//                   )),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "点击事件",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSNoticeBar(
//               close: () {
//                 DSToast.showmessage('你点击了右边的叉叉');
//               },
//               model: DSNoticeBarModel.closeAble,
//               direction: AxisDirection.left,
//               text: ["点击右边的叉叉。"],
//               styles: DSNoticeBarStyles(
//                   containerStyles: DSViewStyles(
//                       backgroundColor: Colors.yellow[50],
//                       paddingHorizontal: 20)),
//             ),
//             DSNoticeBar(
//               click: () {
//                 DSToast.showmessage('你点击了右边的标标');
//               },
//               model: DSNoticeBarModel.link,
//               direction: AxisDirection.left,
//               text: ["点击右边的方向标。"],
//               styles: DSNoticeBarStyles(
//                   containerStyles: DSViewStyles(
//                       backgroundColor: Colors.yellow[50],
//                       paddingHorizontal: 20)),
//             ),
//             DSNoticeBar(
//               speed: 1,
//               duration: 2000,
//               itemClick: (index) {
//                 DSToast.showmessage('你点击了文字${index - 1}');
//               },
//               model: DSNoticeBarModel.link,
//               direction: AxisDirection.up,
//               text: [
//                 "点我点我1",
//                 "点我点我2",
//                 "点我点我3",
//                 "点我点我4",
//               ],
//               styles: DSNoticeBarStyles(
//                   containerStyles: DSViewStyles(
//                       backgroundColor: Colors.yellow[50],
//                       paddingHorizontal: 20)),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
