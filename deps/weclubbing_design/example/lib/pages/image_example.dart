// import 'package:flutter/material.dart';
//
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
//
// import 'package:weclubbing/commons/get_x/get_x.dart';
//
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
//
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///
// mixin TouchableExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         flexDirection: DSViewStylesFlexDirection.row,
//         justifyContent: DSViewStylesJustifyContent.spaceBetween,
//         alignItems: DSViewStylesAlignItems.flexStart,
//         flexWrap: DSViewStylesFlexWrap.wrap,
//         width: double.infinity,
//         paddingHorizontal: 20,
//       );
//
//   ///
//   DSImageStyles get imageStyles => DSImageStyles(
//         containerStyles: DSViewStyles(
//           width: 100,
//           height: 100,
//         ),
//       );
// }
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetImageExample)
// class TouchableExample extends GetView<dynamic> with TouchableExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Image 图片',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         child: DSView(
//           styles: super.containerStyles,
//           children: [
//             DSImage(
//               "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?${DateTime.now().millisecondsSinceEpoch}",
//               styles: super.imageStyles,
//             ),
//             DSImage(
//               "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?${DateTime.now().millisecondsSinceEpoch}",
//               radius: 20,
//               styles: super.imageStyles,
//             ),
//             DSImage(
//               "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?${DateTime.now().millisecondsSinceEpoch}",
//               radius: 20,
//               round: true,
//               styles: super.imageStyles,
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
