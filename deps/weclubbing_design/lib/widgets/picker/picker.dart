// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// /// 左遮罩
// const Widget _leftSelectionOverlay = CupertinoPickerDefaultSelectionOverlay(
//   capRightEdge: false,
// );
//
// /// 中遮罩
// const Widget _centerSelectionOverlay = CupertinoPickerDefaultSelectionOverlay(
//   capLeftEdge: false,
//   capRightEdge: false,
// );
//
// /// 右遮罩
// const Widget _rightSelectionOverlay = CupertinoPickerDefaultSelectionOverlay(
//   capLeftEdge: false,
// );
//
// /// 回调
// typedef DSPickerCallback = Function(
//   List<String?> values,
//   List<int> indexes,
// );
//
// /// 选择器
// class DSPicker extends StatefulWidget {
//   /// 构造
//   const DSPicker({
//     Key? key,
//     required this.data,
//     this.level = 1,
//     this.title,
//     this.confirmText = "确认",
//     this.cancelText = "取消",
//     this.showToolbar = false,
//     this.toolbarPosition = DSPickerToolbarPosition.top,
//     this.loading = false,
//     this.itemHeight = 44.0,
//     this.visibleItemCount = 5,
//     this.defaultIndexes,
//     this.onConfirm,
//     this.onCancel,
//     this.onItemChange,
//     this.onChange,
//     this.theme,
//     this.styles,
//   })  : assert(level >= 1),
//         assert(data.length >= level),
//         assert(itemHeight > 0),
//         assert(visibleItemCount > 0),
//         super(key: key);
//
//   /// 对象数组，配置每一列显示的数据(多列)
//   final List<List<DSPickerDataItem>> data;
//
//   /// 列数
//   final int level;
//
//   /// 顶部栏标题
//   final String? title;
//
//   /// 确认按钮文字
//   final String confirmText;
//
//   /// 取消按钮文字
//   final String cancelText;
//
//   /// 是否显示顶部栏
//   final bool showToolbar;
//
//   /// 顶部栏位置，可选值为bottom
//   final DSPickerToolbarPosition toolbarPosition;
//
//   /// 是否显示加载状态
//   final bool loading;
//
//   /// 选项高度
//   final double itemHeight;
//
//   /// 可见的选项个数
//   final int visibleItemCount;
//
//   /// 默认选中的数组下标
//   final List<int>? defaultIndexes;
//
//   /// 点击取消按钮时触发
//   final DSPickerCallback? onCancel;
//
//   /// 点击完成按钮时触发
//   final DSPickerCallback? onConfirm;
//
//   /// 选项改变时触发
//   final DSPickerCallback? onItemChange;
//
//   /// 选项改变时触发
//   final DSPickerCallback? onChange;
//
//   /// 自定义主题
//   final DSPickerTheme? theme;
//
//   /// 自定义样式
//   final DSPickerStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSPickerStyles get _styles => styles ?? DSPickerStyles(theme: theme);
//
//   @override
//   _DSPicker createState() => _DSPicker();
// }
//
// class _DSPicker extends State<DSPicker> {
//   /// 控制器
//   final List<FixedExtentScrollController> _scrollControllers = [];
//
//   /// 滚动中
//   List<bool> _scrollingStatuses = [];
//
//   /// 对象数组，配置每一列显示的数据(多列)
//   List<List<DSPickerDataItem>> _data = [];
//
//   /// 选中的值数组
//   List<String?> _values = [];
//
//   /// 选中的值下标数组
//   List<int> _indexes = [];
//
//   /// 项是否有更改
//   bool _isItemChanged = false;
//
//   /// 更新状态
//   void changeState({
//     bool initState = false,
//   }) {
//     if (!initState) {
//       _scrollingStatuses = [];
//       _data = [];
//       _values = [];
//       _indexes = [];
//     }
//     final defaultIndexes = widget.defaultIndexes ?? [];
//     List.generate(widget.level, (int index) {
//       List<DSPickerDataItem> dataItems = [];
//       int initialIndex = 0;
//       String? value;
//       if (widget.data.length >= index + 1) {
//         dataItems = widget.data[index];
//         if (defaultIndexes.length >= index + 1 &&
//             widget.data[index].length >= defaultIndexes[index] + 1) {
//           initialIndex = defaultIndexes[index];
//           value = widget.data[index][initialIndex].value;
//         }
//       }
//       _scrollingStatuses.add(false);
//       _data.add(dataItems);
//       _values.add(value);
//       _indexes.add(initialIndex);
//       if (_scrollControllers.length <= index) {
//         _scrollControllers.add(
//           FixedExtentScrollController(initialItem: initialIndex),
//         );
//       }
//     });
//     if (!initState) {
//       WidgetsBinding.instance!.addPostFrameCallback((timeStamp) {
//         final _dataLen = _data.length;
//         for (var index = 0; index < _dataLen; index += 1) {
//           if (_data[index].isNotEmpty) {
//             _scrollControllers[index].position.notifyListeners();
//             _scrollControllers[index].jumpToItem(_indexes[index]);
//           }
//         }
//       });
//     }
//   }
//
//   @override
//   void initState() {
//     changeState(initState: true);
//     super.initState();
//   }
//
//   @override
//   void didUpdateWidget(DSPicker oldWidget) {
//     changeState();
//     super.didUpdateWidget(oldWidget);
//   }
//
//   /// 释放控制器
//   void disposeControllers(List<FixedExtentScrollController?> controllers) {
//     if (controllers.isNotEmpty) {
//       for (final controller in controllers) {
//         controller?.dispose();
//       }
//     }
//   }
//
//   @override
//   void dispose() {
//     disposeControllers(_scrollControllers);
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return DSView(
//       styles: widget._styles.getStackStyles(),
//       children: [
//         DSRow(
//           styles: widget._styles.getContainerStyles(),
//           children: [
//             DSCol(
//               children: [
//                 if (widget.showToolbar &&
//                     widget.toolbarPosition == DSPickerToolbarPosition.top)
//                   renderToolBar(),
//                 DSRow(
//                   children: List.generate(
//                     _data.length,
//                     (index) => buildPicker(_data[index], index),
//                   ),
//                 ),
//                 if (widget.showToolbar &&
//                     widget.toolbarPosition == DSPickerToolbarPosition.bottom)
//                   renderToolBar(),
//               ],
//             )
//           ],
//         ),
//         if (widget.loading) renderLoading(),
//       ],
//     );
//   }
//
//   Widget renderLoading() {
//     return DSView(
//       styles: widget._styles.getLoadingContainerStyles(),
//       children: [
//         DSLoading(
//           color: widget._styles.activeTheme.pickerLoadingIconColor,
//         ),
//       ],
//     );
//   }
//
//   Widget renderToolBar() {
//     return DSRow(
//       justify: DSViewStylesJustifyContent.center,
//       align: DSViewStylesAlignItems.center,
//       styles: widget._styles.getToolBarContainerStyles(),
//       children: [
//         DSButton(
//           underlayColor: Colors.transparent,
//           textWidget: DSTextView(
//             text: widget.cancelText,
//             styles: widget._styles.getCancelTextStyles(),
//           ),
//           onPress: handleCancel,
//           styles: DSButtonStyles(
//             containerStyles: widget._styles.getToolBarButtonStyles(),
//           ),
//         ),
//         DSCol(
//           justify: DSViewStylesJustifyContent.center,
//           align: DSViewStylesAlignItems.center,
//           children: [
//             DSTextView(
//               text: widget.title,
//               styles: widget._styles.getTitleTextStyles(),
//             ),
//           ],
//         ),
//         DSButton(
//           underlayColor: Colors.transparent,
//           textWidget: DSTextView(
//             text: widget.confirmText,
//             styles: widget._styles.getConfirmTextTextStyles(),
//           ),
//           onPress: handleConfirm,
//           styles: DSButtonStyles(
//             containerStyles: widget._styles.getToolBarButtonStyles(),
//           ),
//         ),
//       ],
//     );
//   }
//
//   // Widget buildPicker(List<DSPickerDataItem> items, int itemIndex) {
//   //   late Widget selectionOverlay;
//   //   if (itemIndex == 0) {
//   //     selectionOverlay = _leftSelectionOverlay;
//   //   } else if (_data.length == itemIndex + 1) {
//   //     selectionOverlay = _rightSelectionOverlay;
//   //   } else {
//   //     selectionOverlay = _centerSelectionOverlay;
//   //   }
//   //   return DSCol(
//   //     children: [
//   //       Container(
//   //         width: double.infinity,
//   //         height: widget.visibleItemCount * widget.itemHeight,
//   //         child: NotificationListener<ScrollNotification>(
//   //           onNotification: (ScrollNotification notification) {
//   //             if (notification is ScrollStartNotification) {
//   //               _scrollingStatuses[itemIndex] = true;
//   //             } else if (notification is ScrollEndNotification) {
//   //               _scrollingStatuses[itemIndex] = false;
//   //               handleChanged();
//   //             }
//   //             return false;
//   //           },
//   //           child: CupertinoPicker(
//   //             scrollController: _scrollControllers[itemIndex],
//   //             itemExtent: widget.itemHeight,
//   //             diameterRatio: 1.1,
//   //             onSelectedItemChanged: (selectedIndex) =>
//   //                 handleItemChanged(items, itemIndex, selectedIndex),
//   //             selectionOverlay: selectionOverlay,
//   //             children: buildPickerItem(items),
//   //           ),
//   //         ),
//   //       ),
//   //     ],
//   //   );
//   // }
//   //
//   // List<Widget> buildPickerItem(List<DSPickerDataItem> items) {
//   //   final List<Widget> widgets = [];
//   //   for (int i = 0; i < items.length; i++) {
//   //     final DSPickerDataItem item = items[i];
//   //     widgets.add(
//   //       DSRow(
//   //         justify: DSViewStylesJustifyContent.center,
//   //         align: DSViewStylesAlignItems.center,
//   //         styles: widget._styles.getOptionContainerStyles(
//   //           itemHeight: widget.itemHeight,
//   //         ),
//   //         children: [
//   //           DSTextView(
//   //             text: item.name,
//   //             styles: widget._styles.getOptionTextStyles(),
//   //           ),
//   //         ],
//   //       ),
//   //     );
//   //   }
//   //   return widgets;
//   // }
//
//   Widget buildPicker(List<DSPickerDataItem> items, int itemIndex) {
//     late Widget selectionOverlay;
//     if (itemIndex == 0) {
//       selectionOverlay = _leftSelectionOverlay;
//     } else if (_data.length == itemIndex + 1) {
//       selectionOverlay = _rightSelectionOverlay;
//     } else {
//       selectionOverlay = _centerSelectionOverlay;
//     }
//     return DSCol(
//       children: [
//         Container(
//           width: double.infinity,
//           height: widget.visibleItemCount * widget.itemHeight,
//           child: NotificationListener<ScrollNotification>(
//             onNotification: (ScrollNotification notification) {
//               if (notification is ScrollStartNotification) {
//                 _scrollingStatuses[itemIndex] = true;
//               } else if (notification is ScrollEndNotification) {
//                 _scrollingStatuses[itemIndex] = false;
//                 handleChanged();
//               }
//               return false;
//             },
//             child: CupertinoPicker.builder(
//               scrollController: _scrollControllers[itemIndex],
//               childCount: items.length,
//               itemBuilder: (BuildContext context, int index) =>
//                   buildPickerItem(context, items, index),
//               itemExtent: widget.itemHeight,
//               diameterRatio: 1.1,
//               selectionOverlay: selectionOverlay,
//               onSelectedItemChanged: (selectedIndex) =>
//                   handleItemChanged(items, itemIndex, selectedIndex),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget buildPickerItem(
//       BuildContext context, List<DSPickerDataItem> items, int index) {
//     final item = items[index];
//     return DSRow(
//       justify: DSViewStylesJustifyContent.center,
//       align: DSViewStylesAlignItems.center,
//       styles: widget._styles.getOptionContainerStyles(
//         itemHeight: widget.itemHeight,
//       ),
//       children: [
//         DSTextView(
//           text: item.name,
//           styles: widget._styles.getOptionTextStyles(),
//         ),
//       ],
//     );
//   }
//
//   void handleItemChanged(
//       List<DSPickerDataItem> items, int itemIndex, int selectedIndex) {
//     _isItemChanged = true;
//     _values[itemIndex] =
//         items.length >= selectedIndex + 1 ? items[selectedIndex].value : null;
//     _indexes[itemIndex] = selectedIndex;
//     if (widget.onItemChange != null) {
//       widget.onItemChange!(_values, _indexes);
//     }
//   }
//
//   void handleChanged() {
//     final isScrolling = _scrollingStatuses.contains(true);
//     if (!isScrolling && _isItemChanged) {
//       _isItemChanged = false;
//       if (widget.onChange != null) {
//         widget.onChange!(_values, _indexes);
//       }
//     }
//   }
//
//   void handleCancel() {
//     if (widget.onCancel != null) {
//       widget.onCancel!(_values, _indexes);
//     }
//   }
//
//   void handleConfirm() {
//     if (widget.onConfirm != null) {
//       widget.onConfirm!(_values, _indexes);
//     }
//   }
// }
