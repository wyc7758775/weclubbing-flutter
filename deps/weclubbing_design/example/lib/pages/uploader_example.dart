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
// mixin GridExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
// }
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetUploaderExample)
// class GridExample extends GetView<dynamic> with GridExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Uploader 文件上传',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         child: DSView(
//           styles: super.containerStyles,
//           children: renderExample(),
//         ),
//       ),
//     );
//   }
//
//   ///
//   List<Widget> renderExample() {
//     return [
//       const DSCellGroup(
//         title: '基础用法',
//         children: [],
//       ),
//       const DSUploader(
//         value: [],
//       ),
//       const DSCellGroup(
//         title: '文件预览',
//         children: [],
//       ),
//       DSUploader(
//         value: [
//           DSUploaderItem(
//             url: 'https://img.yzcdn.cn/vant/leaf.jpg',
//           ),
//           DSUploaderItem(
//             url: 'https://img.yzcdn.cn/vant/leaf.jpg',
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '上传状态',
//         children: [],
//       ),
//       DSUploader(
//         value: [
//           DSUploaderItem(
//             url: 'https://img.yzcdn.cn/vant/leaf.jpg',
//             status: DSUploaderStatus.uploading,
//             message: "上传中...",
//           ),
//           DSUploaderItem(
//             url: 'https://img.yzcdn.cn/vant/leaf.jpg',
//             status: DSUploaderStatus.failed,
//             message: "上传失败",
//           ),
//         ],
//       ),
//       const DSCellGroup(
//         title: '禁用文件上传',
//         children: [],
//       ),
//       const DSUploader(
//         disabled: true,
//         value: [],
//       ),
//     ];
//   }
//
//   /// 点击
//   void handlePress() {}
//
//   /// 长按
//   void handleLongPress() {}
// }
