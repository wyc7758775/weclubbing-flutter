// import 'package:flutter/material.dart';
//
//
// /// 侧边导航项
// class DSSidebarItem {
//   /// 标题
//   String? title;
//
//   /// 圆点
//   bool dot;
//
//   /// 徽标
//   int? badge;
//
//   /// 禁用
//   bool disable;
//
//   /// 构造
//   DSSidebarItem({
//     this.title,
//     this.dot = false,
//     this.badge,
//     this.disable = true,
//   });
// }
//
// /// 侧边导航
// class DSSidebar extends StatefulWidget {
//   /// 子项
//   List<DSSidebarItem>? items;
//
//   /// 切换导航项时触发
//   Function(int)? change;
//
//   /// 展示索引
//   int active;
//
//   /// 样式
//   DSSidebarStyles? styles;
//
//   DSSidebarStyles get _styles => styles ?? DSSidebarStyles();
//
//   ///
//   DSSidebar({
//     Key? key,
//     this.items,
//     this.change,
//     this.active = 0,
//     this.styles,
//   }) : super(key: key);
//
//   @override
//   _DSSidebarState createState() => _DSSidebarState();
// }
//
// class _DSSidebarState extends State<DSSidebar> {
//   @override
//   Widget build(BuildContext context) {
//     return DSView(
//       styles: DSViewStyles(
//         flex: 1,
//         justifyContentSize: DSViewStylesJustifyContentSize.max,
//         display: DSViewStylesDisplay.flex,
//       ),
//       children: [
//         Expanded(
//           child: DSView(
//             styles: DSViewStyles(
//               display: DSViewStylesDisplay.flex,
//               flexDirection: DSViewStylesFlexDirection.column,
//             ),
//             children: widget.items!.asMap().keys.map((index) {
//               final DSSidebarItem item = widget.items![index];
//               return DSTouchable(
//                 onPress: () {
//                   if (item.disable) {
//                     widget.active = index;
//                     if (widget.change != null) {
//                       widget.change!(widget.active);
//                     }
//                     setState(() {});
//                   }
//                 },
//                 styles: widget._styles
//                     .getItemContainerStyles(widget.active == index),
//                 children: [
//                   DSView(
//                     styles: widget._styles.getIndicatorContainerStyles(),
//                     children: [
//                       if (widget.active == index)
//                         DSView(
//                           styles: widget._styles.getIndicatorStyles(),
//                         )
//                     ],
//                   ),
//                   if (item.badge != null || item.dot)
//                     DSBadge(
//                       count: item.badge,
//                       dot: item.dot,
//                       child: DSTextView(
//                         text: item.title,
//                         styles: widget._styles.getItemStyles(item.disable),
//                       ),
//                     )
//                   else
//                     Expanded(
//                       child: DSTextView(
//                         text: item.title,
//                         styles: widget._styles.getItemStyles(item.disable),
//                       ),
//                     ),
//                 ],
//               );
//             }).toList(),
//           ),
//         ),
//       ],
//     );
//   }
// }
