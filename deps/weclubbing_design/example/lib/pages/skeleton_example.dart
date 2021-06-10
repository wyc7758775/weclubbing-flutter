// import 'package:flutter/material.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/text_view/text_view.dart';
// import 'package:weclubbing/design_widgets/text_view/text_view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view.dart';
// import 'package:weclubbing/design_widgets/view/view_styles.dart';
// import 'package:weclubbing/design_widgets/view/view_styles_types.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///Radio示例样式
// mixin SwipeExampleStyles {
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
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetSkeletonExample)
// class SwipeExample extends StatefulWidget {
//   @override
//   State<StatefulWidget> createState() {
//     // TODO: implement createState
//     return SwipeExampleState();
//   }
// }
//
// class SwipeExampleState extends State<SwipeExample> with SwipeExampleStyles {
//   int index = 1;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: const DSNavBar(
//           title: 'Swipe 轮播',
//           leftArrow: true,
//           safeAreaInsetTop: true,
//         ),
//         body: DSSkeleton(
//           child: Container(
//             height: 300,
//             child: Row(
//               children: [
//                 Image.network(
//                   "",
//                   width: 100,
//                   height: 100,
//                 ),
//                 Expanded(
//                     child: Column(
//                   children: [
// //                  Row(
// //                    children: [
// //                      Expanded(child: Text(""))
// //                    ],
// //                  ),
// //                  SizedBox(height: 10,),
//                     Text("aaaaaaaaaaaaaaaaaaaaaaaa"),
// //                  SizedBox(height: 10,),
// //                  Text(""),
// //                  SizedBox(height: 10,),
// //                  Text(""),
// //                  SizedBox(height: 10,),
//                   ],
//                 ))
//               ],
//             ),
//           ),
//         ));
//   }
// }
