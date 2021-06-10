// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// /// 选择器
// class DSPickerCascade extends StatefulWidget {
//   /// 构造
//   const DSPickerCascade({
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
//   final List<DSPickerCascadeDataItem> data;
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
//   final DSPickerCallback? onChange;
//
//   /// 自定义主题
//   final DSPickerTheme? theme;
//
//   /// 自定义样式
//   final DSPickerStyles? styles;
//
//   @override
//   _DSPickerCascade createState() => _DSPickerCascade();
// }
//
// class _DSPickerCascade extends State<DSPickerCascade> {
//   /// 对象数组，配置每一列显示的数据(多列)
//   List<List<DSPickerDataItem>> _data = [];
//
//   /// 选中的值下标数组
//   List<int> _indexes = [];
//
//   /// 更新状态
//   void changeState({
//     bool initState = false,
//   }) {
//     List<DSPickerCascadeDataItem> nextData = [...widget.data];
//     final defaultIndexes = [
//       ...(initState ? widget.defaultIndexes : _indexes) ?? []
//     ];
//     if (!initState) {
//       _data = [];
//       _indexes = [];
//     }
//     List.generate(widget.level, (int index) {
//       List<DSPickerDataItem> dataItems = [];
//       int initialIndex = 0;
//       if (nextData.isNotEmpty) {
//         if (defaultIndexes.length >= index + 1) {
//           initialIndex = defaultIndexes[index];
//         }
//         if (nextData.length > initialIndex) {
//           dataItems = [...nextData];
//           nextData = nextData[initialIndex].children ?? [];
//         }
//       }
//       _data.add(dataItems);
//       _indexes.add(initialIndex);
//     });
//     if (!initState) {
//       setState(() {});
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
//   void didUpdateWidget(DSPickerCascade oldWidget) {
//     _indexes = widget.defaultIndexes ?? [];
//     changeState();
//     super.didUpdateWidget(oldWidget);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return DSPicker(
//       data: _data,
//       level: widget.level,
//       title: widget.title,
//       confirmText: widget.confirmText,
//       cancelText: widget.cancelText,
//       showToolbar: widget.showToolbar,
//       toolbarPosition: widget.toolbarPosition,
//       loading: widget.loading,
//       itemHeight: widget.itemHeight,
//       visibleItemCount: widget.visibleItemCount,
//       defaultIndexes: _indexes,
//       onConfirm: widget.onConfirm,
//       onCancel: widget.onCancel,
//       onChange: handleChanged,
//       theme: widget.theme,
//       styles: widget.styles,
//     );
//   }
//
//   void handleChanged(
//     List<String?> values,
//     List<int> indexes,
//   ) {
//     changeIndexes(indexes);
//     changeState();
//     if (widget.onChange != null) {
//       widget.onChange!(values, indexes);
//     }
//   }
//
//   void changeIndexes(List<int> indexes) {
//     final length = indexes.length;
//     bool changed = false;
//     for (var index = 0; index < length; index += 1) {
//       if (!changed) {
//         if (indexes[index] != _indexes[index]) {
//           changed = true;
//         }
//       } else {
//         indexes[index] = 0;
//       }
//     }
//     _indexes = indexes;
//   }
// }
