// import 'package:flutter/material.dart';
//
//
//
// /// 分类选择子项
// class DSTreeSelectItem {
//   /// 标题
//   String? title;
//
//   /// 子项
//   List<DSTreeSelectItem>? items;
//
//   /// 是否禁用
//   bool disable;
//
//   /// 子项选中
//   List<int>? values;
//
//   /// 徽标 数字
//   int? badge;
//
//   /// 徽标 点
//   bool dot;
//
//   /// 自定义内容
//   Widget? view;
//
//   ///
//   DSTreeSelectItem({
//     this.title,
//     this.items,
//     this.disable = true,
//     this.values,
//     this.badge,
//     this.dot = false,
//     this.view,
//   });
// }
//
// /// 分类选择
// class DSTreeSelect extends StatefulWidget {
//   /// 分类选项
//   List<DSTreeSelectItem>? items;
//
//   /// 是否多选
//   bool multiple;
//
//   /// 初始显示
//   int active;
//
//   /// 右侧最大选中个数 ,为0 时不限制
//   int max;
//
//   /// 点击左侧导航触发
//   Function(int)? clickNav;
//
//   /// 点击右侧选择项触发
//   Function({int active, int item, List<List<int>> multiple})? clickItem;
//
//   /// 样式
//   DSTreeSelectStyles? styles;
//
//   DSTreeSelectStyles get _styles => styles ?? DSTreeSelectStyles();
//
//   ///
//   DSTreeSelect({
//     Key? key,
//     required this.items,
//     this.multiple = false,
//     this.active = 0,
//     this.max = 0,
//     this.styles,
//     this.clickNav,
//     this.clickItem,
//   }) : super(key: key);
//
//   @override
//   _DSTreeSelectState createState() => _DSTreeSelectState();
// }
//
// class _DSTreeSelectState extends State<DSTreeSelect> {
// //  int active = 0;
//
// //  List<DSTreeSelectItem>? items;
//
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return DSRow(
//       styles: widget._styles.getContainerStyles(),
//       children: [
//         DSCol(
//           styles: widget._styles.getLeftContainerStyles(),
//           children: [
//             Expanded(
//               child: ListView.builder(
//                 itemCount: (widget.items ?? []).length,
//                 itemBuilder: (BuildContext context, int index) {
//                   final DSTreeSelectItem item = widget.items![index];
//                   return DSTouchable(
//                     onPress: () {
//                       if (item.disable) {
//                         widget.active = index;
//                         if (widget.clickNav != null) {
//                           widget.clickNav!(widget.active);
//                         }
//
//                         setState(() {});
//                       }
//                     },
//                     styles: widget._styles
//                         .getLeftItemContainerStyles(widget.active == index),
//                     children: [
//                       DSView(
//                         styles: DSViewStyles(
//                           flexDirection: DSViewStylesFlexDirection.column,
//                           justifyContent: DSViewStylesJustifyContent.center,
//                           width: 5,
//                           marginRight: 10,
//                         ),
//                         children: [
//                           if (widget.active == index)
//                             DSView(
//                               styles: widget._styles.getIndicatorStyles(),
//                             )
//                         ],
//                       ),
//                       if (item.badge != null || item.dot)
//                         DSBadge(
//                           count: item.badge,
//                           dot: item.dot,
//                           child: DSTextView(
//                             text: item.title,
//                             styles:
//                                 widget._styles.getLeftItemStyles(item.disable),
//                           ),
//                         )
//                       else
//                         Expanded(
//                           child: DSTextView(
//                             text: item.title,
//                             styles:
//                                 widget._styles.getLeftItemStyles(item.disable),
//                           ),
//                         ),
//                     ],
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//         DSCol(
//             flex: 2,
//             styles: DSViewStyles(backgroundColor: Colors.white),
//             children: [
//               widget.items![widget.active].view ??
//                   Expanded(
//                     child: ListView.builder(
//                       itemCount:
//                           (widget.items![widget.active].items ?? []).length,
//                       itemBuilder: (BuildContext context, int index) {
//                         final DSTreeSelectItem item =
//                             widget.items![widget.active].items![index];
//                         return DSTouchable(
//                           onPress: () {
//                             if (!item.disable) {
//                               return;
//                             }
//                             if (widget.items![widget.active].values == null) {
//                               widget.items![widget.active].values = [];
//                             }
//                             if (widget.multiple) {
//                               final int count = getChoose();
//                               bool pass = true;
//                               if (count < widget.max && widget.max > 0) {
//                                 pass = false;
//                               }
//                               if (pass) {
//                                 if (widget.items![widget.active].values!
//                                     .contains(index)) {
//                                   widget.items![widget.active].values!
//                                       .remove(index);
//                                 } else {
//                                   widget.items![widget.active].values!
//                                       .add(index);
//                                 }
//                               }
//                               if (widget.clickItem != null) {
//                                 widget.clickItem!(
//                                     active: widget.active, multiple: getRes());
//                               }
//                             } else {
//                               for (final DSTreeSelectItem temp
//                                   in widget.items!) {
//                                 temp.values = [];
//                               }
//
//                               if (widget
//                                   .items![widget.active].values!.isNotEmpty) {
//                                 widget.items![widget.active].values![0] = index;
//                               } else {
//                                 widget.items![widget.active].values!.add(index);
//                               }
//                               if (widget.clickItem != null) {
//                                 widget.clickItem!(
//                                     active: widget.active, item: index);
//                               }
//                             }
//                             setState(() {});
//                           },
//                           styles: widget._styles.getRightItemContainerStyles(),
//                           children: [
//                             Expanded(
//                               child: DSTextView(
//                                 text: item.title,
//                                 styles: widget._styles.getRightItemStyles(
//                                     widget.items![widget.active].values !=
//                                             null &&
//                                         widget.items![widget.active].values!
//                                             .contains(index),
//                                     item.disable),
//                               ),
//                             ),
//                             if (widget.items![widget.active].values != null &&
//                                 widget.items![widget.active].values!
//                                     .contains(index))
//                               DSIcon(
//                                 DSIcons.success,
//                                 color: widget._styles.activeTheme.activeColor,
//                               )
//                           ],
//                         );
//                       },
//                     ),
//                   ),
//             ]),
//       ],
//     );
//   }
//
//   List<List<int>> getRes() {
//     List<List<int>> res = [];
//
//     for (DSTreeSelectItem item in widget.items!) {
//       res.add(item.values ?? []);
//     }
//
//     return res;
//   }
//
//   /// 获取已选
//   int getChoose() {
//     int count = 0;
//     for (DSTreeSelectItem item in widget.items!) {
//       count += (item.values ?? []).length;
//     }
//     return count;
//   }
// }
