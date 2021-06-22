import 'package:flutter/material.dart';
import 'package:weclubbing_design/helpers/extend_theme.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_theme.dart';

/// swipe外层样式
class DSSwipeIndicatorStyles extends ExtendTheme<DSSwipeTheme> {
  /// 构造
  DSSwipeIndicatorStyles({
    this.padding,
    this.width,
    this.height,
    this.borderRadius,
  }) {
    width = width ?? 10;
    height = height ?? 10;
    borderRadius = borderRadius ?? BorderRadius.circular(10);
  }

  /// 内边距
  EdgeInsets? padding;

  /// 输入框高度
  double? height;

  /// 组件宽
  double? width;

  ///
  BorderRadiusGeometry? borderRadius;
}
