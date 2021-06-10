// import 'package:flutter/material.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/slider/slider.dart';
// import 'package:weclubbing/design_widgets/slider/slider_styles.dart';
// import 'package:weclubbing/design_widgets/slider/slider_theme.dart';
// import 'package:weclubbing/design_widgets/text_view/text_view.dart';
// import 'package:weclubbing/design_widgets/text_view/text_view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view.dart';
// import 'package:weclubbing/design_widgets/view/view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view_styles_types.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///slider示例样式
// mixin SliderExampleStyles {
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
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetSliderExample)
//
// ///slider
// class SliderExample extends GetView<dynamic> with SliderExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'slider 滑块',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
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
//             DSSlider(
//               value: 10,
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "指定范围",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSSlider(
//               value: 0,
//               min: -50,
//               max: 50,
//               dragEnd: (pro) {
//                 DSToast.showmessage(pro.toString());
//               },
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "禁用",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSSlider(
//               value: 30,
//               disabled: false,
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "指定步长",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSSlider(
//               value: 30,
//               step: 10,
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
//             DSSlider(
//               value: 30,
//               styles: DSSliderStyles(
//                   sliderStyles: DSViewStyles(backgroundColor: Colors.red)),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义按钮",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSSlider(
//               max: 1,
//               min: 0,
//               value: 0.5,
//               styles: DSSliderStyles(
//                   containerStyles: DSViewStyles(
//                     backgroundColor: Colors.red,
//                   ),
//                   sliderStyles: DSViewStyles(
//                       width: 40, height: 20, backgroundColor: Colors.yellow)),
//               showLabel: true,
//               change: (pro) {
//                 DSToast.showmessage(pro.toString());
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
