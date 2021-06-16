import 'package:flutter/material.dart';
import 'package:weclubbing_design/helpers/extend_theme.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 搜索样式
class DSIndexBarStyle extends ExtendTheme<DSIndexBarTheme> {
  /// 构造
  DSIndexBarStyle({
    this.padding,
    this.headColor,
    this.childColor,
    this.headTextStyles,
    this.childTextStyles,
    this.dividerColor,
    this.headHeight,
    this.childHeight,
  }) {
    padding ??=
        EdgeInsets.only(
            left: componentTheme.padding!,
            right: componentTheme.padding!,);

    headColor ??= componentTheme.headColor;
    childColor ??= componentTheme.childColor;

    childTextStyles ??= TextStyle(fontSize: componentTheme.childSize,color: componentTheme.childTextColor);
    headTextStyles ??= TextStyle(fontSize: componentTheme.headSize,color: componentTheme.headTextColor);

    dividerColor ??= componentTheme.dividerColor;
    headHeight ??= componentTheme.headHeight;
    childHeight ??= componentTheme.childHeight;
  }

  /// 内边距
  EdgeInsets? padding;

  /// 头背景颜色
  Color? headColor;

  /// 子背景颜色
  Color? childColor;

  /// 头文字样式
  TextStyle? headTextStyles;

  /// 子文字样式
  TextStyle? childTextStyles;

  /// 分割线颜色
  Color? dividerColor;

  /// 头高度
  double? headHeight;

  /// 子高度
  double? childHeight;
  
}
