// import 'dart:async';
//
// import 'package:flutter/material.dart';
//
//
//
// /// 通知栏模式
// enum DSNoticeBarModel {
//   /// 右叉叉
//   closeAble,
//
//   /// 右箭头
//   link,
// }
//
// /// 通知栏
// class DSNoticeBar extends StatefulWidget {
//   /// 通知栏模式
//   DSNoticeBarModel? model;
//
//   /// 展示文字
//   List<String>? text;
//
//   /// 滚动方向
//   AxisDirection direction;
//
//   /// 时间
//   int duration;
//
//   /// 展示组件
//   List<Widget>? children;
//
//   /// 速度
//   double? speed;
//
//   /// 是否滚动    方向是横向生效
//   bool scrollable;
//
//   /// 是否换行
//   bool wrapAble;
//
//   /// 样式
//   DSNoticeBarStyles? styles;
//
//   /// 图标
//   IconData? iconData;
//
//   /// 图标组件
//   Widget? icon;
//
//   /// 点击关闭回调
//   Function? close;
//
//   /// 点击通知栏触发
//   Function? click;
//
//   /// 点击文字项触发  垂直方向生效
//   Function(int index)? itemClick;
//
//   DSNoticeBarStyles get _styles => styles ?? DSNoticeBarStyles();
//
//   /// 构造
//   DSNoticeBar({
//     this.model,
//     this.text,
//     this.direction = AxisDirection.left,
//     this.duration = 1000,
//     this.children,
//     this.speed = 3,
//     this.scrollable = true,
//     this.wrapAble = false,
//     this.iconData,
//     this.icon,
//     this.styles,
//     this.close,
//     this.click,
//     this.itemClick,
//   });
//
//   @override
//   _DSNoticeBarState createState() => _DSNoticeBarState();
// }
//
// class _DSNoticeBarState extends State<DSNoticeBar>
//     with TickerProviderStateMixin {
//   AnimationController? _animationController;
//   Animation<double>? animation;
//
//   Animation<Offset>? animation1;
//   Animation<Offset>? animation2;
//
//   Animation<double>? curve;
//
//   double width = 0, height = 0;
//
//   Timer? _timer;
//
//   double keyWidth = 0;
//   double keyHeight = 0;
//   final GlobalKey _key = GlobalKey();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     if (widget.direction == AxisDirection.left ||
//         widget.direction == AxisDirection.right) {
//       if (!widget.scrollable) {
//         return;
//       }
//
//       double d = widget.text![0].length / widget.speed! * 1000;
//
//       _timer = Timer.periodic(
//           Duration(milliseconds: d.toInt()), (time) => _indexFun());
//
//       _animationController = AnimationController(
//           duration: Duration(milliseconds: d.toInt()), vsync: this);
//     } else {
//       _timer = Timer.periodic(Duration(milliseconds: widget.duration + 2000),
//           (time) => _indexFun());
//
//       _animationController = AnimationController(
//           duration: Duration(milliseconds: widget.duration), vsync: this);
//     }
//
//     curve =
//         CurvedAnimation(parent: _animationController!, curve: Curves.linear);
//
//     if (widget.direction == AxisDirection.left) {
//       animation1 = Tween(begin: const Offset(0, 0), end: const Offset(-1, 0))
//           .animate(curve!);
//     } else if (widget.direction == AxisDirection.right) {
//       animation1 = Tween(begin: const Offset(0, 0), end: const Offset(1, 0))
//           .animate(curve!);
//     } else if (widget.direction == AxisDirection.up) {
//       animation1 = Tween(begin: const Offset(0, 0), end: const Offset(0, -1))
//           .animate(curve!);
//     } else {
//       animation1 = Tween(begin: const Offset(0, 0), end: const Offset(0, 1))
//           .animate(curve!);
//     }
//
//     animation = Tween(begin: 0.0, end: 1.0).animate(curve!)
//       ..addListener(() {
//         setState(() {});
//       });
//
//     Future.delayed(Duration(microseconds: 500), () {
//       _animationController!.forward();
//     });
//   }
//
//   void _indexFun() {
//     if (_animationController != null) {
//       _animationController!.reset();
//       _animationController!.forward();
//     }
//   }
//
//   @override
//   void dispose() {
//     if (_timer != null) {
//       _timer!.cancel();
//       _timer = null;
//     }
//     if (_animationController != null) {
//       _animationController!.stop();
//       _animationController!.dispose();
//       _animationController = null;
//     }
//     super.dispose();
//   }
//
//   Widget getHorizontal(double width) {
//     if (keyWidth == 0) {
//       Future.delayed(const Duration(microseconds: 50), () {
//         final RenderBox renderBox =
//             _key.currentContext!.findRenderObject() as RenderBox;
//
//         keyHeight = renderBox.size.height;
//
//         keyWidth = renderBox.size.width;
//
//         setState(() {});
//       });
//     }
//     return ClipRect(
//       child: DSView(
//         styles: widget._styles.getItemContainerStyles(width, keyHeight),
//         children: [
//           AnimatedBuilder(
//             animation: _animationController!,
//             builder: (BuildContext context, Widget? child) {
//               return DSView(
//                 styles: DSViewStyles(
//                   position: DSViewStylesPosition.absolute,
//                   top: 0,
//                   left: (-keyWidth - (_timer!.tick > 0 ? width : 0)) *
//                           _animationController!.value +
//                       (_timer!.tick > 0 ? width : 0),
//                 ),
//                 children: [
//                   DSTextView(
//                     text: widget.text![0],
//                     key: _key,
//                     styles: widget._styles.getLabelStyles(widget.wrapAble),
//                   )
//                 ],
//               );
//             },
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget getNormalHorizontal(double width) {
//     return Row(
//       children: [
//         Expanded(
//             child: DSTextView(
//           text: widget.text![0],
//           styles: widget._styles.getLabelStyles(widget.wrapAble),
//         ))
//       ],
//     );
//   }
//
//   Widget getVertical(double width) {
//     final int total = (widget.children ?? widget.text!).length;
//     final int count = _timer!.tick % total;
//     return DSTouchable(
//       onPress: () {
//         if (widget.itemClick != null) {
//           widget.itemClick!(count);
//         }
//       },
//       styles: widget._styles.getItemVerticalContainerStyles(width),
//       children: [
//         SingleChildScrollView(
//           physics: NeverScrollableScrollPhysics(),
//           child: Column(
//             children: [
//               SlideTransition(
//                 position: animation1!,
//                 child: widget.children == null
//                     ? Container(
//                         width: width,
//                         constraints: BoxConstraints(
//                           minHeight: widget._styles.getItemVerticalHeight(),
//                         ),
//                         child: Row(
//                           children: [
//                             Expanded(
//                               child: DSTextView(
//                                 text: widget.text![count],
//                                 styles: widget._styles
//                                     .getLabelStyles(widget.wrapAble),
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     : widget.children![count],
//               ),
//               SlideTransition(
//                 position: animation1!,
//                 child: widget.children == null
//                     ? Container(
//                         width: width,
//                         constraints: BoxConstraints(
//                           minHeight: widget._styles.getItemVerticalHeight(),
//                         ),
//                         child: Row(
//                           children: [
//                             Expanded(
//                               child: DSTextView(
//                                 text: widget.text![
//                                     (count == total - 1) ? 0 : (count + 1)],
//                                 styles: widget._styles
//                                     .getLabelStyles(widget.wrapAble),
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     : widget.children![count],
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return DSTouchable(
//       onPress: () {
// //        if()
//       },
//       styles: widget._styles.getContainerStyles(),
//       children: [
//         if (widget.icon != null || widget.iconData != null)
//           widget.icon ??
//               DSIcon(
//                 widget.iconData!,
//                 color: widget._styles.activeTheme.color,
//                 size: widget._styles.activeTheme.iconSize,
//                 styles: widget._styles.getIconContainerStyles(),
//               ),
//         Expanded(
//           child: LayoutBuilder(
//             builder: (BuildContext context, BoxConstraints constraints) {
//               if (widget.direction == AxisDirection.left ||
//                   widget.direction == AxisDirection.right) {
//                 if (widget.scrollable) {
//                   return getHorizontal(constraints.maxWidth);
//                 } else {
//                   return getNormalHorizontal(constraints.maxWidth);
//                 }
//               } else {
//                 return getVertical(constraints.maxWidth);
//               }
//             },
//           ),
//         ),
//         if (widget.model == DSNoticeBarModel.closeAble)
//           DSTouchable(
//             styles:
//                 DSViewStyles(marginLeft: widget._styles.activeTheme.spacing),
//             onPress: () {
//               if (widget.close != null) {
//                 widget.close!();
//               }
//             },
//             child: DSIcon(
//               DSIcons.close,
//               color: widget._styles.activeTheme.color,
//               size: widget._styles.activeTheme.iconSize,
//             ),
//           ),
//         if (widget.model == DSNoticeBarModel.link)
//           DSTouchable(
//             styles:
//                 DSViewStyles(marginLeft: widget._styles.activeTheme.spacing),
//             onPress: () {
//               if (widget.click != null) {
//                 widget.click!();
//               }
//             },
//             child: Icon(
//               Icons.chevron_right,
//               color: widget._styles.activeTheme.color,
//               size: widget._styles.activeTheme.iconSize,
//             ),
//           )
//       ],
//     );
//   }
// }
