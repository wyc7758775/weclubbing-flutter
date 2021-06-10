// import 'dart:ffi';
//
// import 'package:flutter/material.dart';
//
// import 'steps_styles.dart';
//
// ///方向
// enum DSStepsDirection {
//   ///横向
//   horizontal,
//
//   ///纵向
//   vertical
// }
//
// /// 点对齐
// enum DSStepsAlign {
//   /// 前
//   start,
//
//   /// 居中
//   center,
//
//   /// 后
//   end
// }
//
// /// 点位置
// enum DSStepsPosition {
//   /// 前
//   start,
//
//   /// 后
//   end
// }
//
// /// 步骤条
// class DSSteps extends StatefulWidget {
//   ///构造item
//   Widget Function(BuildContext context, int index)? itemBuilder;
//
//   /// 步骤长度
//   int? itemCount;
//
//   /// 当前步骤索引
//   int? active;
//
//   /// 是否滚动
//   bool isScrollable;
//
//   /// 步宽
//   double stepWidth;
//
//   /// 方向
//   DSStepsDirection direction;
//
//   /// 点对齐
//   DSStepsAlign align;
//
//   /// 点位置
//   DSStepsPosition position;
//
//   /// 样式
//   DSStepsStyles? styles;
//
//   /// 自定义已完成组件
//   Widget? finishView;
//
//   /// 自定义未完成组件
//   Widget? unFinishView;
//
//   /// 自定义激活组件
//   Widget? activeView;
//
//   DSStepsStyles get _styles => styles ?? DSStepsStyles();
//
//   ///构造
//   DSSteps(
//       {Key? key,
//       this.itemCount = 0,
//       this.active = 0,
//       required this.itemBuilder,
//       this.isScrollable = false,
//       this.stepWidth = 150,
//       this.align = DSStepsAlign.center,
//       this.position = DSStepsPosition.start,
//       this.styles,
//       this.finishView,
//       this.unFinishView,
//       this.activeView,
//       this.direction = DSStepsDirection.horizontal})
//       : super(key: key);
//
//   @override
//   _DSStepsState createState() => _DSStepsState();
// }
//
// class _DSStepsState extends State<DSSteps> {
//   ScrollController _scrollController = ScrollController();
//
//   int touchIndex = 0;
//
//   double? iconSize;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (widget.direction == DSStepsDirection.horizontal) {
//       return getHorizontalSteps();
//     } else {
//       return getVerticalSteps();
//     }
//   }
//
//   Widget getHorizontalSteps() {
//     return LayoutBuilder(
//         builder: (BuildContext context, BoxConstraints constraints) {
//       final double cellWidth = widget.isScrollable
//           ? widget.stepWidth
//           : (constraints.maxWidth / widget.itemCount!);
//       return DSView(
//         styles: widget._styles.getContainerStyles(),
//         children: [
//           Expanded(
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               controller: _scrollController,
//               itemCount: widget.itemCount,
//               shrinkWrap: true,
//               itemBuilder: (context, index) {
//                 return IntrinsicWidth(
//                   child: DSView(
//                     styles: DSViewStyles(
//                       flexDirection: widget.position == DSStepsPosition.start
//                           ? DSViewStylesFlexDirection.column
//                           : DSViewStylesFlexDirection.columnReverse,
//                     ),
//                     children: [
//                       DSView(
//                         styles: DSViewStyles(
//                           display: DSViewStylesDisplay.flex,
//                           flexDirection: DSViewStylesFlexDirection.row,
//                           alignItems: DSViewStylesAlignItems.center,
//                           height: iconSize,
//                           width: cellWidth,
//                           marginBottom: widget.position == DSStepsPosition.start
//                               ? widget._styles.activeTheme.spacing
//                               : 0,
//                           marginTop: widget.position == DSStepsPosition.end
//                               ? widget._styles.activeTheme.spacing
//                               : 0,
//                         ),
//                         children: [
//                           getLeftLine(index),
//                           getPoint(index),
//                           getRightLine(index)
//                         ],
//                       ),
//                       DSView(
//                         styles: DSViewStyles(
//                             justifyContent: DSViewStylesJustifyContent.center,
//                             width: cellWidth),
//                         children: [widget.itemBuilder!(context, index)],
//                       )
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       );
//     });
//   }
//
//   Widget getVerticalSteps() {
//     return DSView(
//       styles: widget._styles.getContainerStyles(),
//       children: [
//         Expanded(
//           child: ListView.builder(
//             controller: _scrollController,
//             itemCount: widget.itemCount,
//             shrinkWrap: true,
//             itemBuilder: (context, index) {
//               return IntrinsicHeight(
//                 child: DSView(
//                   styles: DSViewStyles(
//                     flexDirection: widget.position == DSStepsPosition.start
//                         ? DSViewStylesFlexDirection.row
//                         : DSViewStylesFlexDirection.rowReverse,
//                   ),
//                   children: [
//                     DSView(
//                       styles: DSViewStyles(
//                           flexDirection: DSViewStylesFlexDirection.column,
//                           alignItems: DSViewStylesAlignItems.center,
//                           marginRight: widget.position == DSStepsPosition.start
//                               ? widget._styles.activeTheme.spacing
//                               : 0,
//                           marginLeft: widget.position == DSStepsPosition.end
//                               ? widget._styles.activeTheme.spacing
//                               : 0,
//                           width: iconSize),
//                       children: [
//                         getLeftLine(index),
//                         getPoint(index),
//                         getRightLine(index),
//                       ],
//                     ),
//                     Expanded(child: widget.itemBuilder!(context, index))
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget getLeftLine(int index) {
//     return DSView(
//         styles: widget._styles.getFinishLineStyles(widget.direction,
//             widget.align, index, widget.itemCount!, widget.active!));
//   }
//
//   Widget getRightLine(int index) {
//     return DSView(
//         styles: widget._styles.getUnFinishLineStyles(widget.direction,
//             widget.align, index, widget.itemCount!, widget.active!));
//   }
//
//   Widget getPoint(int index) {
//     if (widget.active! > index) {
//       return getFinishPoint();
//     } else if (widget.active == index) {
//       return getActivePoint();
//     } else {
//       return getUnfinished();
//     }
//   }
//
//   Widget getFinishPoint() {
//     return widget.finishView ??
//         DSView(
//           styles: widget._styles.getFinishPointStyles(),
//         );
//   }
//
//   Widget getActivePoint() {
//     final GlobalKey _point = GlobalKey();
//
//     if (iconSize == null) {
//       Future.delayed(const Duration(microseconds: 50), () {
//         RenderBox renderBox =
//             _point.currentContext!.findRenderObject() as RenderBox;
//
//         iconSize = renderBox.size.width;
//
//         setState(() {});
//       });
//     }
//
//     return widget.activeView == null
//         ? DSView(
//             key: _point,
//             styles: widget._styles.getActivePointStyles(),
//           )
//         : DSView(
//             key: _point,
//             children: [widget.activeView!],
//           );
//   }
//
//   Widget getUnfinished() {
//     return widget.unFinishView ??
//         DSView(
//           styles: widget._styles.getUnFinishPointStyles(),
//         );
//   }
// }
