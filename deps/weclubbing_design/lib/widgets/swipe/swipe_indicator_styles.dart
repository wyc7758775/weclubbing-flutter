import 'package:flutter/material.dart';

/// swipe外层样式
class DSSwipeIndicatorStyles {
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
