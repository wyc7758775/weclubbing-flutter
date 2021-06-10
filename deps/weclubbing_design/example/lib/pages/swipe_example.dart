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
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetSwipeExample)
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
//       appBar: const DSNavBar(
//         title: 'Swipe 轮播',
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
//             DSSwipe(
//               styles: DSSwipeStyles(containerStyles: DSViewStyles(height: 150)),
//               children: [
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[100],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "1",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[200],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "2",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[300],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "3",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[400],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "4",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[500],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "5",
//                     )
//                   ],
//                 ),
//               ],
//             ),
//             DSSwipe(
//               styles: DSSwipeStyles(containerStyles: DSViewStyles(height: 300)),
//               children: [
//                 Image.network(
//                     "https://images.tmtpost.com/uploads/images/2019/05/20190515105802283.jpg"),
//                 Image.network(
//                     "https://pic.17qq.com/img_biaoqing/85444342.jpeg"),
//                 Image.network(
//                     "https://inews.gtimg.com/newsapp_match/0/8386734743/0.jpg"),
//                 Image.network(
//                     "https://s.glen.cn/Upload/r1/054101015C8C827D8B6C068C230A8725.jpg"),
//               ],
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "监听change事件",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSSwipe(
//               autoPlay: false,
//               onChange: (index) {
//                 DSToast.showmessage(index.toString());
//               },
//               styles: DSSwipeStyles(containerStyles: DSViewStyles(height: 150)),
//               children: [
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[100],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "1",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[200],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "2",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[300],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "3",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[400],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "4",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[500],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "5",
//                     )
//                   ],
//                 ),
//               ],
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "纵向滚动",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSSwipe(
//               scrollDirection: Axis.vertical,
//               indicatorPosition: DSViewStylesStackAlignment.centerStart,
//               styles: DSSwipeStyles(containerStyles: DSViewStyles(height: 150)),
//               children: [
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[100],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "1",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[200],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "2",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[300],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "3",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[400],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "4",
//                     )
//                   ],
//                 ),
//               ],
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "监听 点击",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSSwipe(
//               click: (index) {
//                 DSToast.showmessage(index.toString());
//               },
//               styles: DSSwipeStyles(containerStyles: DSViewStyles(height: 150)),
//               children: [
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[100],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "1",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[200],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "2",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[300],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "3",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[400],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "4",
//                     )
//                   ],
//                 ),
//               ],
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义指示器",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSSwipe(
//               styles: DSSwipeStyles(containerStyles: DSViewStyles(height: 150)),
//               indicator: DSView(
//                 styles: DSViewStyles(
//                     padding: 5,
//                     backgroundColor: Colors.white.withOpacity(0.1),
//                     justifyContentSize: DSViewStylesJustifyContentSize.min,
//                     right: 20),
//                 children: [
//                   DSTextView(
//                     text: "$index/4",
//                   )
//                 ],
//               ),
//               indicatorPosition: DSViewStylesStackAlignment.bottomEnd,
//               onChange: (index) {
//                 this.index = index;
//                 setState(() {});
//               },
//               children: [
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[100],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "1",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[200],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "2",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[300],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "3",
//                     )
//                   ],
//                 ),
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 150,
//                       width: MediaQuery.of(context).size.width,
//                       backgroundColor: Colors.blue[400],
//                       justifyContent: DSViewStylesJustifyContent.center,
//                       alignItems: DSViewStylesAlignItems.center),
//                   children: [
//                     DSTextView(
//                       text: "4",
//                     )
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
