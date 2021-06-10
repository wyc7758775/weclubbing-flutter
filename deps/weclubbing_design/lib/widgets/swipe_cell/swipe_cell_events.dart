import 'package:flutter/widgets.dart';

/// 打开事件
class DSSwipeCellOpenEvent {
  ///
  DSSwipeCellOpenEvent({
    required this.key,
  });

  /// 健
  final Key key;
}

/// 拉满事件
class DSSwipeCellPullLastButtonEvent {
  ///
  DSSwipeCellPullLastButtonEvent({
    required this.key,
    required this.isPullingOut,
  });

  /// 健
  final Key key;

  /// 是否拉满
  final bool isPullingOut;
}

/// 拉满后覆盖事件
class DSSwipeCellPullLastButtonToCoverCellEvent {
  ///
  DSSwipeCellPullLastButtonToCoverCellEvent({
    required this.key,
  });

  /// 健
  final Key key;
}

/// 忽略输入事件，如点击等
class DSSwipeCellIgnorePointerEvent {
  ///
  DSSwipeCellIgnorePointerEvent({
    required this.ignore,
  });

  /// 是否忽略
  final bool ignore;
}

/// 关闭嵌套按钮事件
class DSSwipeCellCloseNestedActionEvent {
  ///
  DSSwipeCellCloseNestedActionEvent({
    required this.key,
  });

  /// 健
  final Key key;
}

/// 编辑事件
class DSSwipeCellEditingEvent {
  ///
  DSSwipeCellEditingEvent({
    required this.editing,
  });

  /// 是否编辑
  final bool editing;
}

/// 选择事件
class DSSwiperCellSelectedEvent {
  ///
  DSSwiperCellSelectedEvent({
    required this.selected,
  });

  /// 是否选中
  final bool selected;
}
