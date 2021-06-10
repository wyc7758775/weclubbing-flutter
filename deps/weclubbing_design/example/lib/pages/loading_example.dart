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
// /// 样式
// mixin LoadingExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
// }
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetLoadingExample)
// class LoadingExample extends GetView<dynamic> with LoadingExampleStyles {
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
//       appBar: AppBar(title: DSTextView(text: 'Loading 加载')),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20.0),
//         child: DSView(
//           styles: super.containerStyles,
//           children: const [
//             DSLoading(
//               type: DSLoadingType.circular,
//             ),
//             DSLoading(
//               type: DSLoadingType.spinner,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
