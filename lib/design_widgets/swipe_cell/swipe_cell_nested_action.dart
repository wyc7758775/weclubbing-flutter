import 'package:flutter/material.dart';

/// 嵌套按钮
class DSSwipeCellNestedAction {
  ///
  DSSwipeCellNestedAction({
    this.icon,
    this.iconWidget,
    this.text,
    this.textWidget,
    this.child,
    this.nestedWidth,
    this.curve = Curves.easeOutQuart,
    this.impactWhenShowing = false,
  });

  /// 图标
  final IconData? icon;

  /// 图标组件
  final Widget? iconWidget;

  /// 文字
  final String? text;

  /// 文字组件
  final Widget? textWidget;

  /// 子项
  final Widget? child;

  /// 宽度
  final double? nestedWidth;

  /// 动画曲线
  final Curve curve;

  /// 震动反馈
  final bool impactWhenShowing;
}
