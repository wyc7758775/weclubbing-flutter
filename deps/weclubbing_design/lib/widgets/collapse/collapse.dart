// import 'dart:math';
//
// import 'package:flutter/material.dart';
//
//
// /// 折叠面板项
// class DSCollapseItem {
//   /// 标题
//   String? title;
//
//   /// 副标题
//   String? subTitle;
//
//   /// 右标题
//   String? value;
//
//   /// 右标题描述
//   String? valueDescribe;
//
//   /// 图标
//   IconData iconData;
//
//   /// 图标组件
//   Widget? icon;
//
//   /// 是否显示
//   bool show;
//
//   /// 自定义View
//   Widget? collapseView;
//
//   /// 子组件
//   Widget? child;
//
//   /// 禁用
//   bool disable;
//
//   AnimationController? _controller;
//
//   /// 构造
//   DSCollapseItem({
//     this.title,
//     this.show = true,
//     this.subTitle,
//     this.value,
//     this.valueDescribe,
//     this.iconData = Icons.keyboard_arrow_down,
//     this.icon,
//     this.collapseView,
//     this.disable = true,
//     this.child,
//   });
// }
//
// /// 折叠面板
// class DSCollapse extends StatefulWidget {
//   /// 子组件
//   List<DSCollapseItem>? items;
//
//   /// 是否开启手风琴模式(同时只有一项展开)
//   bool accordion;
//
//   /// 折叠面板样式
//   DSCollapseStyles? styles;
//
//   DSCollapseStyles get _styles => styles ?? DSCollapseStyles();
//
//   /// 构造
//   DSCollapse({
//     this.items,
//     this.accordion = false,
//     this.styles,
//   });
//
//   @override
//   _DSCollapseState createState() => _DSCollapseState();
// }
//
// class _DSCollapseState extends State<DSCollapse> with TickerProviderStateMixin {
//   AnimationController? _animationController;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     _animationController = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 300));
//   }
//
//   @override
//   void dispose() {
//     // TODO: implement dispose
//     super.dispose();
//     _animationController!.dispose();
//   }
//
//   void checkController() {
//     if (widget.items != null && widget.items!.isNotEmpty) {
//       if (widget.items![0]._controller == null) {
//         for (final DSCollapseItem item in widget.items!) {
//           item._controller = AnimationController(
//               vsync: this, duration: const Duration(milliseconds: 300));
//         }
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     checkController();
//     return DSView(
//       styles: widget._styles.getContainerStyles(),
//       children: getItems(),
//     );
//   }
//
//   List<Widget> getItems() {
//     final List<Widget> items = [];
//
//     for (int i = 0; i < widget.items!.length; i++) {
//       items.add(ClipRect(
//         child: DSView(
//           styles: DSViewStyles(
//             flexDirection: DSViewStylesFlexDirection.column,
//           ),
//           children: [
//             DSTouchable(
//               onPress: () {
//                 if (widget.items![i].disable) {
//                   itemClick(i);
//                 }
//               },
//               styles: widget._styles.getItemTitleBarContainerStyles(),
//               children: [
//                 Expanded(
//                   child: widget.items![i].collapseView ??
//                       DSView(
//                         styles: DSViewStyles(
//                             flexDirection: DSViewStylesFlexDirection.column),
//                         children: [
//                           DSView(
//                             styles: DSViewStyles(
//                                 justifyContentSize:
//                                     DSViewStylesJustifyContentSize.max),
//                             children: [
//                               DSView(
//                                 styles: DSViewStyles(
//                                   flex: 1,
//                                 ),
//                                 children: [
//                                   DSTextView(
//                                     text: widget.items![i].title,
//                                     styles: widget._styles.getTitleStyles(
//                                         widget.items![i].disable),
//                                   )
//                                 ],
//                               ),
//                               DSTextView(
//                                 text: widget.items![i].value,
//                                 styles: widget._styles
//                                     .getValueStyles(widget.items![i].disable),
//                               )
//                             ],
//                           ),
//                           if (widget.items![i].subTitle != null ||
//                               widget.items![i].valueDescribe != null)
//                             DSView(
//                               children: [
//                                 DSView(
//                                   styles: DSViewStyles(
//                                     flex: 1,
//                                   ),
//                                   children: [
//                                     DSTextView(
//                                       text: widget.items![i].subTitle,
//                                       styles: widget._styles.getSubTitleStyles(
//                                           widget.items![i].disable),
//                                     )
//                                   ],
//                                 ),
//                                 DSTextView(
//                                   text: widget.items![i].valueDescribe,
//                                   styles: widget._styles.getValueDescribeStyles(
//                                       widget.items![i].disable),
//                                 )
//                               ],
//                             ),
//                         ],
//                       ),
//                 ),
//                 if (widget.items![i].icon != null ||
//                     widget.items![i].iconData != null)
//                   DSView(
//                     styles: DSViewStyles(
//                       marginLeft: 10,
//                     ),
//                     children: [
//                       RotationTransition(
//                         turns: Tween(begin: 0.5, end: 0.0)
//                             .animate(widget.items![i]._controller!),
//                         child: widget.items![i].icon ??
//                             DSIcon(
//                               widget.items![i].iconData,
//                               color: widget._styles.activeTheme.iconColor,
//                               size: widget._styles.activeTheme.iconSize,
//                               styles: widget._styles.getIconStyles(),
//                             ),
//                       )
//                     ],
//                   )
//               ],
//             ),
//             if (widget.items![i].child != null) getChild(i)
//           ],
//         ),
//       ));
//     }
//
//     return items;
//   }
//
//   void itemClick(int index) {
//     if (widget.accordion) {
//       for (int i = 0; i < widget.items!.length; i++) {
//         DSCollapseItem item = widget.items![i];
//         if (i != index) {
//           if (item.show) {
//             item.show = false;
//             widget.items![i]._controller!.reset();
//             widget.items![i]._controller!.forward();
//           }
//         }
//       }
//     }
//
//     widget.items![index].show = !widget.items![index].show;
//     if (widget.items![index].show) {
//       widget.items![index]._controller!.reverse();
//     } else {
//       widget.items![index]._controller!.reset();
//       widget.items![index]._controller!.forward();
//     }
//   }
//
//   Widget getChild(int i) {
//     return ClipRect(
//       child: SlideTransition(
//         position: Tween(begin: Offset(0.0, 0.0), end: Offset(0.0, -1.0))
//             .animate(widget.items![i]._controller!),
//         child: SizeTransition(
//             sizeFactor: Tween(begin: 1.0, end: 0.0)
//                 .animate(widget.items![i]._controller!),
//             child: widget.items![i].child),
//       ),
//     );
//   }
// }
