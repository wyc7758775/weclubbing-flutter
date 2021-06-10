// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
//
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
//
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// /// 样式
// mixin TagExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
// }
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetTagExample)
// class TagExample extends StatefulWidget {
//   @override
//   _TagExampleState createState() => _TagExampleState();
// }
//
// ///
// class _TagExampleState extends State<TagExample> with TagExampleStyles {
//   bool _closed = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Tag 标签',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         child: DSView(
//           styles: super.containerStyles,
//           children: [
//             DSCellGroup(
//               title: '基础用法',
//               children: [
//                 DSCell(
//                   title: 'primary 类型',
//                   rightIconWidget: const DSTag(
//                     type: DSTagType.primary,
//                     text: '标签',
//                   ),
//                 ),
//                 DSCell(
//                   title: 'success 类型',
//                   rightIconWidget: const DSTag(
//                     type: DSTagType.success,
//                     text: '标签',
//                   ),
//                 ),
//                 DSCell(
//                   title: 'danger 类型',
//                   rightIconWidget: const DSTag(
//                     type: DSTagType.danger,
//                     text: '标签',
//                   ),
//                 ),
//                 DSCell(
//                   title: 'warning 类型',
//                   rightIconWidget: const DSTag(
//                     type: DSTagType.warning,
//                     text: '标签',
//                   ),
//                 ),
//                 DSCell(
//                   title: 'normal 类型',
//                   rightIconWidget: const DSTag(
//                     // type: DSTagType.normal,
//                     text: '标签',
//                   ),
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: '样式风格',
//               children: [
//                 DSCell(
//                   title: '空心样式',
//                   rightIconWidget: const DSTag(
//                     type: DSTagType.primary,
//                     plain: true,
//                     text: '标签',
//                   ),
//                 ),
//                 DSCell(
//                   title: '圆角样式',
//                   rightIconWidget: const DSTag(
//                     type: DSTagType.primary,
//                     round: true,
//                     text: '标签',
//                   ),
//                 ),
//                 DSCell(
//                   title: '标记样式',
//                   rightIconWidget: const DSTag(
//                     type: DSTagType.primary,
//                     mark: true,
//                     text: '标签',
//                   ),
//                 ),
//                 DSCell(
//                   title: '可关闭样式',
//                   rightIconWidget: DSTag(
//                     type: DSTagType.primary,
//                     show: !_closed,
//                     closeable: true,
//                     text: '标签',
//                     onPress: () {},
//                     onClose: () {
//                       setState(() {
//                         _closed = true;
//                       });
//                     },
//                   ),
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: '标签大小',
//               children: [
//                 DSCell(
//                   title: '小号标签',
//                   rightIconWidget: const DSTag(
//                     type: DSTagType.primary,
//                     size: DSTagSize.normal,
//                     text: '标签',
//                   ),
//                 ),
//                 DSCell(
//                   title: '中号标签',
//                   rightIconWidget: const DSTag(
//                     type: DSTagType.primary,
//                     size: DSTagSize.medium,
//                     text: '标签',
//                   ),
//                 ),
//                 DSCell(
//                   title: '大号标签',
//                   rightIconWidget: const DSTag(
//                     type: DSTagType.primary,
//                     size: DSTagSize.large,
//                     text: '标签',
//                   ),
//                 ),
//               ],
//             ),
//             DSCellGroup(
//               title: '自定义颜色',
//               children: [
//                 DSCell(
//                   title: '背景颜色',
//                   rightIconWidget: const DSTag(
//                     color: Color(0xff7232dd),
//                     text: '标签',
//                   ),
//                 ),
//                 DSCell(
//                   title: '文字颜色',
//                   rightIconWidget: const DSTag(
//                     color: Color(0xffffe1e1),
//                     textColor: Color(0xffad0000),
//                     text: '标签',
//                   ),
//                 ),
//                 DSCell(
//                   title: '空心颜色',
//                   rightIconWidget: const DSTag(
//                     color: Color(0xff7232dd),
//                     plain: true,
//                     text: '标签',
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
