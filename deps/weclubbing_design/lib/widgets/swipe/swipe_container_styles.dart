import 'package:flutter/material.dart';
import 'package:weclubbing_design/helpers/extend_theme.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_theme.dart';

/// swipe外层样式
class DSSwipeContainerStyles extends ExtendTheme<DSSwipeTheme> {
  /// 构造
  DSSwipeContainerStyles({
    this.padding,
    this.width,
    this.height,
    this.color,
  }) {
    height = height ?? 220;
    color = color ?? Colors.transparent;
  }

  /// 内边距
  EdgeInsets? padding;

  /// 输入框高度
  double? height;

  /// 组件宽
  double? width;

  /// 背景颜色
  Color? color;
}
