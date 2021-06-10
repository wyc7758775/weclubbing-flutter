// import 'package:flutter/cupertino.dart';
//
// import 'swipe_cell.dart';
// import 'swipe_cell_action.dart';
//
// /// 滑动单元格数据
// class DSSwipeCellData extends InheritedWidget {
//   /// 构造
//   const DSSwipeCellData({
//     required Widget child,
//     required this.actions,
//     required this.contentHeight,
//     required this.willPull,
//     required this.currentOffset,
//     required this.fullDraggable,
//     required this.parentKey,
//     required this.firstActionWillCoverAllSpaceOnDeleting,
//     required this.contentWidth,
//     required this.totalActionsWidth,
//     required this.parentState,
//   }) : super(child: child);
//
//   /// 按钮集合
//   final List<DSSwipeCellAction> actions;
//
//   /// 当前偏移
//   final double currentOffset;
//
//   /// 是否允许滑动拉满
//   final bool fullDraggable;
//
//   /// 父键
//   final Key parentKey;
//
//   ///
//   final bool firstActionWillCoverAllSpaceOnDeleting;
//
//   /// 宽度
//   final double contentWidth;
//
//   /// 高度
//   final double contentHeight;
//
//   /// 按钮总宽度
//   final double totalActionsWidth;
//
//   /// 是否拉满
//   final bool willPull;
//
//   /// 父组件
//   final DSSwipeCellState parentState;
//
//   ///
//   static DSSwipeCellData of(BuildContext context) {
//     return context.dependOnInheritedWidgetOfExactType(aspect: DSSwipeCellData)!;
//   }
//
//   ///
//   @override
//   bool updateShouldNotify(DSSwipeCellData oldWidget) {
//     return oldWidget.actions != actions ||
//         oldWidget.currentOffset != currentOffset ||
//         oldWidget.fullDraggable != fullDraggable ||
//         oldWidget.parentKey != parentKey ||
//         oldWidget.firstActionWillCoverAllSpaceOnDeleting !=
//             firstActionWillCoverAllSpaceOnDeleting ||
//         oldWidget.contentWidth != contentWidth ||
//         oldWidget.totalActionsWidth != totalActionsWidth ||
//         oldWidget.willPull != willPull ||
//         oldWidget.contentHeight != contentHeight;
//   }
// }
