// import 'package:flutter/material.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/radio/radio_styles.dart';
// import 'package:weclubbing/design_widgets/radio/radio_theme.dart';
// import 'package:weclubbing/design_widgets/rate/rate.dart';
// import 'package:weclubbing/design_widgets/rate/rate_style.dart';
// import 'package:weclubbing/design_widgets/rate/rate_theme.dart';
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
// mixin RateExampleStyles {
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
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetRateExample)
// class RateExample extends GetView<dynamic> with RateExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'radio 评分',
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
//             DSRate(
//               rate: 3.0,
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
//             DSRate(
//               rate: 3.9,
//               selectedImage: const DSIcon(
//                 DSIcons.share,
//                 size: 25,
//               ),
//               unSelectedImage: const DSIcon(
//                 DSIcons.shareO,
//                 size: 25,
//               ),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义样式",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSRate(
//               rate: 3.2,
//               styles: DSRateStyles(
//                   theme: DSRateTheme(
//                 size: 30,
//                 selectedColor: Colors.blue,
//                 unSelectedColor: Colors.green,
//                 spacing: 15,
//               )),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "半星",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSRate(
//               rate: 3.2,
//               allowHalf: true,
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义数量",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSRate(
//               rate: 3.2,
//               max: 7,
//               allowHalf: true,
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
//             DSRate(
//               rate: 3.2,
//               disable: false,
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "只读状态",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSRate(
//               rate: 3.2,
//               readOnly: true,
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "监听change事件",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSRate(
//               rate: 3.2,
//               onChange: (rate) {
//                 DSToast.showmessage(rate.toString());
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
