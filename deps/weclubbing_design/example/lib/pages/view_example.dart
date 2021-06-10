// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
//
// import 'package:weclubbing/commons/get_x/get_x.dart';
//
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
//
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///
// mixin ViewExampleStyles {
//   ///
//   DSViewStyles get stackContainerStyles => DSViewStyles(
//         display: DSViewStylesDisplay.stack,
//       );
//
//   ///
//   DSViewStyles get redContainerStyles => DSViewStyles(
//         position: DSViewStylesPosition.absolute,
//         top: 50,
//         left: 50,
//         flexDirection: DSViewStylesFlexDirection.row,
//         justifyContent: DSViewStylesJustifyContent.spaceEvenly,
//         alignItems: DSViewStylesAlignItems.flexStart,
//         flexWrap: DSViewStylesFlexWrap.wrap,
//         width: 300,
//         height: 150,
//         borderWidth: 1,
//         // overflow: ViewStylesOverflow.hidden,
//         // paddingHorizontal: 200,
//         // opacity: 0.5,
//         // elevation: 100,
//         // borderRadius: 150,
//         backgroundColor: Colors.red,
//         shadow: const BoxShadow(
//           color: Colors.green,
//           offset: Offset(10, 10),
//           blurRadius: 10,
//         ),
//       );
//
//   ///
//   DSViewStyles get blueContainerStyles => DSViewStyles(
//         flexDirection: DSViewStylesFlexDirection.column,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         width: double.infinity,
//         height: 1500,
//         // paddingVertical: 50,
//         backgroundColor: Colors.blue,
//       );
//
//   ///
//   DSViewStyles get greenChildStyles => DSViewStyles(
//         // flex: 1,
//         width: 50,
//         height: 50,
//         backgroundColor: Colors.green,
//         shadow: const BoxShadow(
//           color: Colors.green,
//           offset: Offset.zero,
//           blurRadius: 10,
//         ),
//       );
//
//   ///
//   DSViewStyles get yellowChildStyles => DSViewStyles(
//         // flex: 1,
//         width: 40,
//         height: 40,
//         backgroundColor: Colors.yellow,
//         shadow: const BoxShadow(
//           color: Colors.green,
//           offset: Offset.zero,
//           blurRadius: 10,
//         ),
//       );
// }
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetViewExample)
// class ViewExample extends GetView<dynamic> with ViewExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'View 视图',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         child: DSView(
//           styles: super.stackContainerStyles,
//           children: [
//             DSView(
//               styles: super.redContainerStyles,
//               children: [
//                 DSView(styles: super.greenChildStyles),
//                 DSView(styles: super.yellowChildStyles),
//                 DSView(styles: super.greenChildStyles),
//                 DSView(styles: super.yellowChildStyles),
//                 DSView(styles: super.greenChildStyles),
//                 DSView(styles: super.yellowChildStyles),
//                 DSView(styles: super.greenChildStyles),
//                 DSView(styles: super.yellowChildStyles),
//                 DSView(styles: super.greenChildStyles),
//                 DSView(styles: super.yellowChildStyles),
//               ],
//             ),
//             DSView(
//               styles: super.blueContainerStyles,
//               children: [
//                 DSView(styles: super.greenChildStyles),
//                 DSView(styles: super.yellowChildStyles),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
