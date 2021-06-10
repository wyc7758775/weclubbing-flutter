// import 'dart:ui';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import 'package:get/get.dart' as getx;
//
// /// 图片预览位置
// enum DSImagePreviewPosition {
//   /// 左上
//   topLeft,
//
//   /// 右上
//   topRight,
//
//   /// 左下
//   bottomLeft,
//
//   /// 右下
//   bottomRight,
// }
//
// /// 图片预览
// class DSImagePreview {
//   /// 图片预览
//   static void showImages({
//     List<String>? images,
//     List<Widget>? children,
//     int? startPosition,
//     bool? showIndex,
//     bool? showIndicators,
//     bool? loop,
//     Function? onClose,
//     Function(int index)? onchange,
//     Function(int index, double scale)? onScale,
//     bool? asyncClose,
//     double? maxZoom,
//     double? minZoom,
//     bool? closeable,
//     IconData? closeIcon,
//     Widget? closeWidget,
//     DSImagePreviewPosition? closeIconPosition,
//   }) {
// //    Navigator.push<dynamic>(
// //      getx.Get.context!,
// //      PopRoute<dynamic>(child: DSImagePreviewWidget(images: images,)),
// //    );
//
// //    DSPopup.show(
// //        showIcon: false,
// //        iconPosition: DSPopupIconPosition.bottomRight,
// //        child: DSImagePreviewWidget());
//
//     DSPopup.show(
//       child: DSImagePreviewWidget(
//         images: images,
//         startPosition: startPosition,
//         showIndex: showIndex,
//         showIndicators: showIndicators,
//         loop: loop,
//         onClose: onClose,
//         onChange: onchange,
//         onScale: onScale,
//         asyncClose: asyncClose,
//         maxZoom: maxZoom,
//         minZoom: minZoom,
//         closeable: closeable,
//         closeIcon: closeIcon,
//         closeWidget: closeWidget,
//         closeIconPosition: closeIconPosition,
//         children: children,
//       ),
//     );
//   }
// }
//
// /// 图片预览组件
// class DSImagePreviewWidget extends StatefulWidget {
//   /// 图片列表
//   List<String>? images;
//
//   /// 自定义组件
//   List<Widget>? children;
//
//   /// 起始位置索引
//   int? startPosition;
//
//   /// 是否显示页码
//   bool? showIndex;
//
//   /// 是否显示指示器
//   bool? showIndicators;
//
//   /// 是否循环
//   bool? loop;
//
//   /// 关闭回调
//   Function? onClose;
//
//   /// 切换回调
//   Function(int index)? onChange;
//
//   /// 缩放回调
//   Function(int index, double scale)? onScale;
//
//   /// 是否开启异步关闭
//   bool? asyncClose;
//
//   /// 最大缩放比例
//   double? maxZoom;
//
//   /// 最小缩放比例
//   double? minZoom;
//
//   /// 是否显示关闭图标
//   bool? closeable;
//
//   /// 关闭图标
//   IconData? closeIcon;
//
//   /// 关闭组件
//   Widget? closeWidget;
//
//   /// 关闭组件位置
//   DSImagePreviewPosition? closeIconPosition;
//
//   ///
//   DSImagePreviewWidget({
//     Key? key,
//     this.images,
//     this.children,
//     this.startPosition,
//     this.showIndex,
//     this.showIndicators,
//     this.loop,
//     this.onClose,
//     this.onChange,
//     this.onScale,
//     this.asyncClose,
//     this.maxZoom,
//     this.minZoom,
//     this.closeable,
//     this.closeIcon,
//     this.closeWidget,
//     this.closeIconPosition,
//   }) : super(key: key);
//
//   @override
//   _DSImagePreviewWidgetState createState() => _DSImagePreviewWidgetState();
// }
//
// class _DSImagePreviewWidgetState extends State<DSImagePreviewWidget> {
//   int index = 1;
//
//   double scale = 1;
//
//   @override
//   Widget build(BuildContext context) {
//     List<Widget> list = [];
//
//     if (widget.images != null) {
//       for (String temp in widget.images!) {
//         list.add(Image.network(temp));
//       }
//     }
//     if (widget.children != null) {
//       list = widget.children!;
//     }
//
//     for (Widget child in list) {
//       child = Transform.scale(
//         scale: scale,
//         child: GestureDetector(
//             onScaleUpdate: (detail) {
//               print(detail);
//               scale = detail.scale;
//               setState(() {});
//             },
//             child: child),
//       );
//     }
//
//     return DSView(
//       styles: DSViewStyles(
//           width: MediaQuery.of(context).size.width,
//           height: MediaQuery.of(context).size.height,
//           display: DSViewStylesDisplay.stack,
//           backgroundColor: Color(0xb0000000)),
//       children: [
//         DSSwipe(
//           page: widget.startPosition ?? 0,
//           autoPlay: widget.loop ?? false,
//           indicatorPosition: DSViewStylesStackAlignment.topCenter,
//           onChange: (i) {
//             scale = 1;
//             index = i;
//             setState(() {});
//           },
//           indicator: DSView(
//             styles: DSViewStyles(
//                 height: 45,
//                 width: MediaQuery.of(context).size.width,
//                 marginTop: MediaQueryData.fromWindow(window).padding.top,
//                 justifyContent: DSViewStylesJustifyContent.spaceBetween,
//                 alignItems: DSViewStylesAlignItems.center,
//                 paddingHorizontal: 20),
//             children: [
//               const Opacity(
//                 opacity: 0,
//                 child: DSIcon(
//                   DSIcons.close,
//                   size: 30,
//                 ),
//               ),
//               DSTextView(
//                 text: "$index / ${widget.images!.length}",
//                 styles: DSTextViewStyles(color: Colors.white),
//               ),
//               DSTouchable(
//                 onPress: () {
//                   close();
//                 },
//                 children: [
//                   if (widget.closeable ?? false)
//                     widget.closeWidget ??
//                         DSIcon(
//                           DSIcons.close,
//                           size: 30,
//                           color: Colors.white,
//                         )
//                 ],
//               )
//             ],
//           ),
//           click: (index) {
//             close();
//           },
//           children: list,
//         ),
//       ],
//     );
//   }
//
//   void close() {
//     Navigator.pop(context);
//     if (widget.onClose != null) {
//       widget.onClose!();
//     }
//   }
// }
