// import 'package:flutter/material.dart';
//
//
// /// 级联选项
// class DSCascadedOption {
//   /// 标题
//   String? name;
//
//   /// 值
//   String? code;
//
//   /// 提示文案
//   String? placeholder;
//
//   /// 是否选中
//   bool? checked;
//
//   /// 选中项索引
//   int? select;
//
//   /// 子项
//   List<DSCascadedOption>? items;
//
//   /// 构造
//   DSCascadedOption({
//     this.name,
//     this.code,
//     this.placeholder,
//     this.checked,
//     this.select,
//     this.items,
//   });
// }
//
// /// 级联选择
// class DSCascaded {
//   static void show({
//     String? title,
//     List<int>? values,
//     String? placeholder,
//     List<DSCascadedOption>? options,
//     bool? closeable,
//     bool? isAsync,
//     DSCascadedStyles? styles,
//     Function({List<int> values, Function(List<DSCascadedOption>) optionGetter})?
//         change,
//     Function({List<int> values, List<DSCascadedOption> options})? finish,
//   }) {
//     DSCascadedUtil().show(
//         placeholder: placeholder,
//         options: options,
//         isAsync: isAsync,
//         values: values,
//         styles: styles,
//         change: change,
//         finish: finish);
//   }
// }
//
// /// 级联选择工具
// class DSCascadedUtil {
//   static final DSCascadedUtil _singleton = DSCascadedUtil._getInstance();
//
//   /// 工厂
//   factory DSCascadedUtil() {
//     return _singleton;
//   }
//
//   /// 单例
//   DSCascadedUtil._getInstance();
//
//   void show({
//     String? title,
//     List<int>? values,
//     String? placeholder,
//     bool? closeable,
//     bool? isAsync,
//     DSCascadedStyles? styles,
//     List<DSCascadedOption>? options,
//     Function({List<int> values, Function(List<DSCascadedOption>) optionGetter})?
//         change,
//     Function({List<int> values, List<DSCascadedOption> options})? finish,
//   }) {
//     final Widget child = DSCascadedView(
//       placeholder: placeholder,
//       options: options,
//       values: values,
//       styles: styles,
//       change: change,
//       finish: finish,
//       isAsync: isAsync,
//     );
//
//     DSPopup.show(
//       child: child,
//       position: DSPopupPosition.bottom,
//     );
//   }
// }
//
// /// 级联组件
// class DSCascadedView extends StatefulWidget {
//   /// 标题
//   String? title;
//
//   /// 是否显示关闭按钮
//   bool? closeable;
//
//   /// 已选值
//   List<int>? values;
//
//   /// 第一个提示语
//   String? placeholder;
//
//   /// 是否异步调用数据
//   bool? isAsync;
//
//   /// 级联样式
//   DSCascadedStyles? styles;
//
//   /// 所有选项
//   List<DSCascadedOption>? options;
//
//   /// 值改变,若是异步，optionGetter回传新的 List<DSCascadedOption
//   Function({List<int> values, Function(List<DSCascadedOption>) optionGetter})?
//       change;
//
//   /// 完成回调
//   Function({List<int> values, List<DSCascadedOption> options})? finish;
//
//   DSCascadedStyles get _styles => styles ?? DSCascadedStyles();
//
//   /// 构造
//   DSCascadedView({
//     this.title,
//     this.closeable,
//     this.values,
//     this.placeholder,
//     this.options,
//     this.change,
//     this.styles,
//     this.finish,
//     this.isAsync,
//   });
//
//   @override
//   _DSCascadedViewState createState() => _DSCascadedViewState();
// }
//
// class _DSCascadedViewState extends State<DSCascadedView>
//     with TickerProviderStateMixin {
//   int level = 0;
//   List<DSCascadedOption> list = [];
//
//   late TabController _tabController;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     widget.values ??= [];
//
//     if (widget.values!.isNotEmpty) {
//       for (int i = 0; i < widget.values!.length; i++) {
//         final DSCascadedOption option = DSCascadedOption();
//
//         if (i == 0) {
//           option.placeholder = widget.placeholder;
//           option.items = widget.options;
//           option.name = widget.options![widget.values![i]].name;
//         } else {
//           final temp = list[i - 1].items![widget.values![i - 1]];
//
//           option.placeholder = temp.placeholder;
//           option.items = temp.items;
//           option.name = temp.name;
//         }
//
//         list.add(option);
//       }
//       level = widget.values!.length - 1;
//     } else {
//       final DSCascadedOption option = DSCascadedOption();
//
//       option.placeholder = widget.placeholder;
//       option.items = widget.options;
//
//       list.add(option);
//     }
//
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return DSView(
//       styles: DSViewStyles(
//         flexDirection: DSViewStylesFlexDirection.column,
//         padding: 20,
//         width: MediaQuery.of(context).size.width,
//         height: MediaQuery.of(context).size.height * 2 / 3,
//       ),
//       children: [
// //        SingleChildScrollView(
// //          scrollDirection: Axis.horizontal,
// //          child: DSView(
// //            styles: DSViewStyles(
// //                height: 70, alignItems: DSViewStylesAlignItems.center,flexDirection: DSViewStylesFlexDirection.row),
// //            children: getTab(),
// //          ),
// //        ),
//         getTabs(),
//         Expanded(
//           child: MediaQuery.removePadding(
//             removeTop: true,
//             removeBottom: true,
//             context: context,
//             child: ListView.builder(
//               itemCount: list[level].items!.length,
//               itemBuilder: (context, index) {
//                 bool check = false;
//                 if ((widget.values ?? []).length > level) {
//                   check = widget.values![level] == index;
//                 }
//
//                 return DSTouchable(
//                   onPress: () {
//                     list[level].name = list[level].items![index].name;
//
//                     if ((widget.values ?? []).length < (level + 1)) {
//                       widget.values!.add(index);
//
//                       if ((list[level].items![index].items ?? []).isNotEmpty) {
//                         final DSCascadedOption temp = DSCascadedOption();
//                         temp.items = list[level].items![index].items;
//                         temp.placeholder =
//                             list[level].items![index].placeholder;
//                         list.add(temp);
//
//                         if (widget.change != null) {
//                           widget.change!(values: widget.values!);
//                         }
//
//                         level += 1;
//                       } else {
//                         if (widget.isAsync ?? false) {
//                           if (widget.change != null) {
//                             widget.change!(
//                                 values: widget.values!,
//                                 optionGetter: (options) {
//                                   final DSCascadedOption temp =
//                                       DSCascadedOption();
//                                   temp.items = options;
//                                   temp.placeholder =
//                                       list[level].items![index].placeholder;
//                                   list.add(temp);
//
//                                   level += 1;
//
//                                   setState(() {});
//                                 });
//                           }
//                         } else {
//                           Navigator.pop(context);
//                           if (widget.finish != null) {
//                             widget.finish!(
//                                 values: widget.values!, options: list);
//                           }
//                         }
//                       }
//                     } else {
//                       widget.values![level] = index;
//                       for (int i = widget.values!.length - 1; i > level; i--) {
//                         widget.values!.removeAt(i);
//                       }
//                       list[level].name = list[level].items![index].name;
//                       for (int i = list.length - 1; i > level; i--) {
//                         list.removeAt(i);
//                       }
//                       if ((list[level].items![index].items ?? []).isNotEmpty) {
//                         final DSCascadedOption temp = DSCascadedOption();
//                         temp.items = list[level].items![index].items;
//                         temp.placeholder =
//                             list[level].items![index].placeholder;
//                         list.add(temp);
//
//                         if (widget.change != null) {
//                           widget.change!(values: widget.values!);
//                         }
//
//                         level += 1;
//                       } else {
//                         if (widget.isAsync ?? false) {
//                           if (widget.change != null) {
//                             widget.change!(
//                                 values: widget.values!,
//                                 optionGetter: (options) {
//                                   final DSCascadedOption temp =
//                                       DSCascadedOption();
//                                   temp.items = options;
//                                   temp.placeholder =
//                                       list[level].items![index].placeholder;
//                                   list.add(temp);
//
//                                   level += 1;
//
//                                   setState(() {});
//                                 });
//                           }
//                         } else {
//                           Navigator.pop(context);
//                           if (widget.finish != null) {
//                             widget.finish!(
//                                 values: widget.values!, options: list);
//                           }
//                         }
//                       }
//                     }
//
//                     setState(() {});
//                   },
//                   styles: widget._styles.getOptionStyles(),
//                   children: [
//                     DSTextView(
//                         text: list[level].items![index].name,
//                         styles: widget._styles.getOptionLabelStyles(check)),
//                     if (check)
//                       DSIcon(
//                         DSIcons.success,
//                         size: widget._styles.activeTheme.iconSize,
//                         color: widget._styles.activeTheme.activeColor,
//                       )
//                   ],
//                 );
//               },
//             ),
//           ),
//         )
//       ],
//     );
//   }
//
//   Widget getTabs() {
//     _tabController = TabController(length: list.length, vsync: this);
//
//     if (level <= _tabController.length) {
//       _tabController.index = level;
//     }
//
//     _tabController.addListener(() {
//       level = _tabController.index;
//       setState(() {});
//     });
//
//     final List<DSTabBarItem> tabs = [];
//
//     for (int i = 0; i < list.length; i++) {
//       tabs.add(DSTabBarItem(
//         text: list[i].name ?? list[i].placeholder,
//         styles: widget._styles.getTabBarItemStyles(),
//       ));
//     }
//
//     return DSTabBar(
//       controller: _tabController,
//       border: false,
//       scrollspy: true,
//       activeColor: widget._styles.activeTheme.activeColor,
//       indicatorColor: widget._styles.activeTheme.activeColor,
//       safeAreaInsetBottom: true,
//       styles: widget._styles.getTabBarStyles(),
//       children: tabs,
//     );
//   }
// }
