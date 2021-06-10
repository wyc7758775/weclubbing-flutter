// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import 'package:event_bus/event_bus.dart';
//
// import 'swipe_cell_events.dart';
// import 'swipe_cell_types.dart';
//
// /// 滑动单元格控制器
// class DSSwipeCellController {
//   /// 构造
//   DSSwipeCellController({this.selectedIndexPathsChangeCallback});
//
//   /// 选择回调
//   DSSwipeCellSelectedIndexPathsChangeCallback? selectedIndexPathsChangeCallback;
//
//   /// 事件总线
//   EventBus eventBus = EventBus();
//
//   /// 选中项
//   Set<int> selected = {};
//
//   /// 是否处于编辑模式
//   bool isEditing = false;
//
//   /// 开启编辑
//   void enableEditing() {
//     isEditing = true;
//     _fireEditingEvent(editing: true);
//   }
//
//   /// 关闭编辑
//   void disableEditing() {
//     isEditing = false;
//     _fireEditingEvent(editing: false);
//   }
//
//   /// 切换编辑
//   void toggleEditing() {
//     if (isEditing) {
//       selectedIndexPathsChangeCallback?.call(selected.toList(), false, 0);
//     }
//     isEditing = !isEditing;
//     _fireEditingEvent(editing: isEditing);
//   }
//
//   /// 获取已选中项索引集合
//   List<int> getSelectedIndexPaths({bool sorted = false}) {
//     final List<int> res = List.from(selected);
//     if (sorted) {
//       res.sort((d1, d2) {
//         return d1.compareTo(d2);
//       });
//     }
//     return res;
//   }
//
//   /// 删除项
//   /// 调用此方法后，需[setState]更新所属数据源
//   void deleteCellAt({required List<int> indexPaths}) {
//     for (final index in indexPaths) {
//       selected.remove(index);
//     }
//   }
//
//   /// 关闭所有打开项
//   void closeAllOpenCell() {
//     eventBus.fire(DSSwipeCellOpenEvent(key: UniqueKey()));
//   }
//
//   /// 选中项
//   void selectCellAt({required List<int> indexPaths}) {
//     for (final index in indexPaths) {
//       selected.add(index);
//     }
//     selectedIndexPathsChangeCallback?.call(indexPaths, true, selected.length);
//     eventBus.fire(DSSwiperCellSelectedEvent(selected: true));
//   }
//
//   /// 取消选中项
//   void deselectCellAt({required List<int> indexPaths}) {
//     for (final index in indexPaths) {
//       selected.remove(index);
//     }
//     selectedIndexPathsChangeCallback?.call(indexPaths, false, selected.length);
//     eventBus.fire(DSSwiperCellSelectedEvent(selected: false));
//   }
//
//   /// 选中所有项
//   void selectAll({required int dataLength}) {
//     final List<int> selectedList = List.generate(dataLength, (index) => index);
//     selected.addAll(selectedList);
//     selectedIndexPathsChangeCallback?.call(selectedList, true, dataLength);
//     eventBus.fire(DSSwiperCellSelectedEvent(selected: true));
//   }
//
//   /// 取消选中所有项
//   void deselectAll() {
//     final List<int> deselectedList = selected.toList();
//     selected.clear();
//     selectedIndexPathsChangeCallback?.call(
//         deselectedList, false, selected.length);
//     eventBus.fire(DSSwiperCellSelectedEvent(selected: false));
//   }
//
//   /// 发送编辑事件
//   void _fireEditingEvent({required bool editing}) {
//     eventBus.fire(DSSwipeCellEditingEvent(editing: editing));
//   }
// }
