/// 搜索框形状
enum DSSearchShape {
  /// 方形
  square,

  /// 圆形
  round,
}

/// 显示清除图标的时机
enum DSSearchClearTrigger {
  /// 输入框不为空时展示
  always,

  /// 输入框聚焦且不为空时展示
  focus,
}

/// 输入框内容对齐方式
enum DSSearchInputAlign {
  /// 左边对齐
  left,

  /// 中间对齐
  center,

  /// 右边对齐
  right,
}
