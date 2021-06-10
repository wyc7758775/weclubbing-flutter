// import 'package:flutter/foundation.dart';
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
// mixin SidebarExampleStyles {
//   ///标题容器样式
//   DSViewStyles get titleContainerStyle => DSViewStyles(
//         height: 60,
//         justifyContent: DSViewStylesJustifyContent.spaceAround,
//         alignItems: DSViewStylesAlignItems.center,
//       );
//
//   DSViewStyles get widgetContainerStyle => DSViewStyles(
//         justifyContent: DSViewStylesJustifyContent.spaceAround,
//         alignItems: DSViewStylesAlignItems.center,
//       );
//
//   ///标题文字样式
//   DSTextViewStyles get titleStyle => DSTextViewStyles(color: Color(0xff999999));
// }
//
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetSidebarExample)
// class SidebarExample extends StatefulWidget {
//   @override
//   State<StatefulWidget> createState() {
//     // TODO: implement createState
//     return SidebarExampleState();
//   }
// }
//
// class SidebarExampleState extends State<SidebarExample>
//     with SidebarExampleStyles {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Sidebar 侧边导航',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: Column(
//         children: [
//           DSView(
//             styles: super.titleContainerStyle,
//             children: [
//               DSTextView(
//                 text: "基础用法",
//               ),
//               DSTextView(
//                 text: "徽标提示",
//               ),
//             ],
//           ),
//           DSView(
//             styles: super.widgetContainerStyle,
//             children: [
//               DSView(
//                 styles: DSViewStyles(width: 120),
//                 children: [
//                   DSSidebar(
//                     items: [
//                       DSSidebarItem(title: "标签名"),
//                       DSSidebarItem(title: "标签名"),
//                       DSSidebarItem(title: "标签名"),
//                     ],
//                   )
//                 ],
//               ),
//               DSView(
//                 styles: DSViewStyles(width: 120),
//                 children: [
//                   DSSidebar(
//                     items: [
//                       DSSidebarItem(title: "标签名", dot: true),
//                       DSSidebarItem(title: "标签名", badge: 5),
//                       DSSidebarItem(title: "标签名", badge: 99),
//                     ],
//                   )
//                 ],
//               ),
//             ],
//           ),
//           DSView(
//             styles: super.titleContainerStyle,
//             children: [
//               DSTextView(text: "禁用选项"),
//               DSTextView(
//                 text: "监听切换事件",
//               ),
//             ],
//           ),
//           DSView(
//             styles: super.widgetContainerStyle,
//             children: [
//               DSView(
//                 styles: DSViewStyles(width: 120),
//                 children: [
//                   DSSidebar(
//                     items: [
//                       DSSidebarItem(title: "标签名"),
//                       DSSidebarItem(
//                         title: "标签名",
//                         disable: false,
//                       ),
//                       DSSidebarItem(title: "标签名"),
//                     ],
//                   )
//                 ],
//               ),
//               DSView(
//                 styles: DSViewStyles(width: 120),
//                 children: [
//                   DSSidebar(
//                     change: (index) {
//                       DSNotify.show(message: "$index");
//                     },
//                     items: [
//                       DSSidebarItem(title: "标签名"),
//                       DSSidebarItem(title: "标签名"),
//                       DSSidebarItem(title: "标签名"),
//                     ],
//                   )
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
