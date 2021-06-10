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
// mixin TreeSelectExampleStyles {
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
//     name: DesignWidgetExamplePageKeys.designWidgetTreeSelectExample)
// class TreeSelectExample extends StatefulWidget {
//   @override
//   State<StatefulWidget> createState() {
//     // TODO: implement createState
//     return TreeSelectExampleState();
//   }
// }
//
// class TreeSelectExampleState extends State<TreeSelectExample>
//     with TreeSelectExampleStyles {
//   int index = 1;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'TreeSelect 分类选择',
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
//                   text: "单选模式",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             Container(
//               height: 300,
//               child: DSTreeSelect(
//                 items: [
//                   DSTreeSelectItem(title: "浙江浙江浙", items: [
//                     DSTreeSelectItem(title: "杭州", items: [
//                       DSTreeSelectItem(title: 'aa'),
//                     ]),
//                     DSTreeSelectItem(
//                       title: "温州",
//                     ),
//                     DSTreeSelectItem(
//                       title: "宁波",
//                     ),
//                     DSTreeSelectItem(
//                       title: "义务",
//                       disable: false,
//                     )
//                   ]),
//                   DSTreeSelectItem(title: "江苏", items: [
//                     DSTreeSelectItem(
//                       title: "南京",
//                     ),
//                     DSTreeSelectItem(
//                       title: "无锡",
//                     ),
//                     DSTreeSelectItem(
//                       title: "徐州",
//                     ),
//                     DSTreeSelectItem(
//                       title: "苏州",
//                     )
//                   ]),
//                   DSTreeSelectItem(title: "福建", items: [], disable: false),
//                 ],
//               ),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "多选模式",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             Container(
//               height: 300,
//               child: DSTreeSelect(
//                 multiple: true,
//                 items: [
//                   DSTreeSelectItem(title: "浙江浙江浙江浙江浙江浙江浙江浙江", items: [
//                     DSTreeSelectItem(
//                       title: "杭州",
//                     ),
//                     DSTreeSelectItem(
//                       title: "温州",
//                     ),
//                     DSTreeSelectItem(
//                       title: "宁波",
//                     ),
//                     DSTreeSelectItem(title: "义务")
//                   ]),
//                   DSTreeSelectItem(title: "江苏", items: [
//                     DSTreeSelectItem(
//                       title: "南京",
//                     ),
//                     DSTreeSelectItem(
//                       title: "无锡",
//                     ),
//                     DSTreeSelectItem(
//                       title: "徐州",
//                     ),
//                     DSTreeSelectItem(
//                       title: "苏州",
//                     )
//                   ]),
//                   DSTreeSelectItem(title: "福建", items: [], disable: false),
//                 ],
//               ),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义内容",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             Container(
//               height: 300,
//               child: DSTreeSelect(
//                 multiple: true,
//                 items: [
//                   DSTreeSelectItem(
//                       title: "分组1",
//                       view: Image.network(
//                           "https://images.tmtpost.com/uploads/images/2019/05/20190515105802283.jpg")),
//                   DSTreeSelectItem(
//                       title: "分组2",
//                       view: Image.network(
//                           "https://s.glen.cn/Upload/r1/054101015C8C827D8B6C068C230A8725.jpg")),
//                 ],
//               ),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "徽标提示",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             Container(
//               height: 300,
//               child: DSTreeSelect(
//                 multiple: true,
//                 items: [
//                   DSTreeSelectItem(title: "浙江", dot: true, items: [
//                     DSTreeSelectItem(
//                       title: "杭州",
//                     ),
//                     DSTreeSelectItem(
//                       title: "温州",
//                     ),
//                     DSTreeSelectItem(
//                       title: "宁波",
//                     ),
//                     DSTreeSelectItem(title: "义务")
//                   ]),
//                   DSTreeSelectItem(title: "江苏", badge: 3, items: [
//                     DSTreeSelectItem(
//                       title: "南京",
//                     ),
//                     DSTreeSelectItem(
//                       title: "无锡",
//                     ),
//                     DSTreeSelectItem(
//                       title: "徐州",
//                     ),
//                     DSTreeSelectItem(
//                       title: "苏州",
//                     )
//                   ]),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
