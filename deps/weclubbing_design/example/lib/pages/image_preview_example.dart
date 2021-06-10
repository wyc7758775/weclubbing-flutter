// import 'dart:ui';
//
// import 'package:flutter/material.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///Radio示例样式
// mixin ImagePreviewExampleStyles {
//   /// 标题容器样式
//   DSViewStyles get titleContainerStyle => DSViewStyles(
//         height: 50,
//         flexDirection: DSViewStylesFlexDirection.row,
//         alignItems: DSViewStylesAlignItems.center,
//       );
//
//   ///
//   DSViewStyles get rowContainerStyles => DSViewStyles(
//       height: 60,
//       borderBottomWidth: 0.5,
//       alignItems: DSViewStylesAlignItems.center,
//       justifyContent: DSViewStylesJustifyContent.spaceBetween,
//       borderBottomColor: Colors.grey[300]);
//
//   /// 标题文字样式
//   DSTextViewStyles get titleStyle => DSTextViewStyles(color: Color(0xff999999));
// }
//
// @GetXRouteGetPage(
//     name: DesignWidgetExamplePageKeys.designWidgetImagePreviewExample)
// class ImagePreviewExample extends StatefulWidget {
//   @override
//   _ImagePreviewExampleState createState() => _ImagePreviewExampleState();
// }
//
// class _ImagePreviewExampleState extends State<ImagePreviewExample>
//     with ImagePreviewExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'ImagePreview 图片预览',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.only(left: 20, right: 20),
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
//             DSCell(
//               title: '预览图片',
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(0);
//               },
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "传入配置项",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSCell(
//               title: '指定初始位置',
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {},
//             ),
//             DSCell(
//               title: '展示关闭按钮',
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {},
//             ),
//             DSCell(
//               title: '监听关闭事件',
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {},
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "异步关闭",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSCell(
//               title: '异步关闭',
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {},
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "组件调用",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSCell(
//               title: '组件调用',
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {},
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   void _click(int tag) {
//     switch (tag) {
//       case 0:
//         DSImagePreview.showImages(
//           images: [
//             "https://images.tmtpost.com/uploads/images/2019/05/20190515105802283.jpg",
//             "https://pic.17qq.com/img_biaoqing/85444342.jpeg",
//             "https://inews.gtimg.com/newsapp_match/0/8386734743/0.jpg",
//             "https://s.glen.cn/Upload/r1/054101015C8C827D8B6C068C230A8725.jpg",
//           ],
//         );
//         break;
//     }
//   }
// }
