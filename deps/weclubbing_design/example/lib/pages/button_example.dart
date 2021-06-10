// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
//
// import 'package:weclubbing/commons/get_x/get_x.dart';
//
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart'
//     hide DSIcon, DSIcons;
//
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetButtonExample)
// class ButtonExample extends GetView<dynamic> {
//   ///
//   Widget title(String title) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 20),
//       child:
//           Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Button 按钮',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         child: Container(
//           padding: EdgeInsets.symmetric(horizontal: 10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: <Widget>[
//               title("默认按钮"),
//               Wrap(
//                 spacing: 12,
//                 runSpacing: 12,
//                 children: <Widget>[
//                   DSButton(
//                     text: "默认按钮",
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.primary,
//                     text: "主要按钮",
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.success,
//                     text: "成功按钮",
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.danger,
//                     text: "危险按钮",
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.warning,
//                     text: "警告按钮",
//                     onPress: () {},
//                   ),
//                 ],
//               ),
//               title("朴素按钮"),
//               Wrap(
//                 spacing: 12,
//                 runSpacing: 12,
//                 children: <Widget>[
//                   DSButton(
//                     type: DSButtonType.success,
//                     text: "朴素按钮",
//                     plain: true,
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.primary,
//                     text: "朴素按钮",
//                     plain: true,
//                     onPress: () {},
//                   ),
//                 ],
//               ),
//               title("细边框"),
//               Wrap(
//                 spacing: 12,
//                 runSpacing: 12,
//                 children: <Widget>[
//                   DSButton(
//                     type: DSButtonType.success,
//                     text: "朴素按钮",
//                     plain: true,
//                     hairline: true,
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.primary,
//                     text: "朴素按钮",
//                     plain: true,
//                     hairline: true,
//                     onPress: () {},
//                   ),
//                 ],
//               ),
//               title("禁用状态"),
//               Wrap(
//                 spacing: 12,
//                 runSpacing: 12,
//                 children: <Widget>[
//                   DSButton(
//                     type: DSButtonType.success,
//                     text: "禁用状态",
//                     disabled: true,
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.primary,
//                     text: "禁用状态",
//                     disabled: true,
//                     onPress: () {},
//                   ),
//                 ],
//               ),
//               title("加载状态"),
//               Wrap(
//                 spacing: 12,
//                 runSpacing: 12,
//                 children: <Widget>[
//                   DSButton(
//                     text: "加载状态",
//                     loading: true,
//                     loadingText: '加载中...',
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.success,
//                     text: "加载状态",
//                     loading: true,
//                     loadingText: '加载中...',
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.primary,
//                     text: "加载状态",
//                     loading: true,
//                     loadingText: '加载中...',
//                     onPress: () {},
//                   ),
//                 ],
//               ),
//               title("按钮形状"),
//               Wrap(
//                 spacing: 12,
//                 runSpacing: 12,
//                 children: <Widget>[
//                   DSButton(
//                     type: DSButtonType.success,
//                     text: "方形按钮",
//                     square: true,
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.primary,
//                     text: "圆形按钮",
//                     round: true,
//                     onPress: () {},
//                   ),
//                 ],
//               ),
//               // TODO 图标按钮
//               // title("图标按钮"),
//               title("按钮尺寸"),
//               Wrap(
//                 spacing: 12,
//                 runSpacing: 12,
//                 children: <Widget>[
//                   DSButton(
//                     type: DSButtonType.success,
//                     size: DSButtonSize.large,
//                     text: "大号按钮",
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.success,
//                     size: DSButtonSize.normal,
//                     text: "普通按钮",
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.success,
//                     size: DSButtonSize.small,
//                     text: "小型按钮",
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.success,
//                     size: DSButtonSize.mini,
//                     text: "迷你按钮",
//                     onPress: () {},
//                   ),
//                 ],
//               ),
//               title("块级元素"),
//               Wrap(
//                 spacing: 12,
//                 runSpacing: 12,
//                 children: <Widget>[
//                   DSButton(
//                     type: DSButtonType.success,
//                     size: DSButtonSize.large,
//                     text: "块级元素",
//                     block: true,
//                     onPress: () {},
//                   ),
//                 ],
//               ),
//               title("自定义颜色"),
//               Wrap(
//                 spacing: 12,
//                 runSpacing: 12,
//                 children: <Widget>[
//                   DSButton(
//                     type: DSButtonType.success,
//                     size: DSButtonSize.large,
//                     text: "单色按钮",
//                     color: const Color(0xFF7232DD),
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.success,
//                     size: DSButtonSize.large,
//                     text: "单色按钮",
//                     color: const Color(0xFF7232DD),
//                     plain: true,
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.normal,
//                     size: DSButtonSize.large,
//                     text: "渐变色按钮",
//                     gradientColor: const LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [Colors.blueAccent, Colors.redAccent]),
//                     plain: true,
//                     onPress: () {},
//                   ),
//                   DSButton(
//                     type: DSButtonType.normal,
//                     size: DSButtonSize.large,
//                     text: "渐变色按钮",
//                     gradientColor: const RadialGradient(
//                         radius: 2,
//                         colors: [Colors.blueAccent, Colors.redAccent]),
//                     plain: true,
//                     onPress: () {},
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
