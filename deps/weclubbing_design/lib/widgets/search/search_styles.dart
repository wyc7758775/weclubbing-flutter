import 'package:flutter/material.dart';
import 'package:weclubbing_design/helpers/extend_theme.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';

/// 搜索样式
class DSSearchStyles extends ExtendTheme<DSSearchTheme> {
  /// 构造
  DSSearchStyles({
    this.padding,
    this.color,
    this.backgroundColor,
    this.width,
    this.height,
    this.labelPadding,
    this.labelColor,
    this.labelSize,
    this.iconColor,
    this.iconSize,
    this.clearSize,
    this.clearColor,
    this.iconPadding,
    this.clearPadding,
    this.aheadPadding,
    this.actionPadding,
    this.hintSize,
    this.hintColor,
    this.textColor,
    this.textSize,
  }) {
    padding = padding ??
        EdgeInsets.only(
            left: componentTheme.padding!,
            right: componentTheme.padding!,
            top: 6,
            bottom: 6);
    color = color ?? componentTheme.color;
    backgroundColor = backgroundColor ?? componentTheme.backgroundColor;
    height = height ?? componentTheme.height;
    labelPadding = labelPadding ?? componentTheme.labelPadding;
    labelColor = labelColor ?? componentTheme.labelColor;
    labelSize = labelSize ?? componentTheme.labelSize;
    iconColor = iconColor ?? componentTheme.iconColor;
    iconSize = iconSize ?? componentTheme.iconSize;
    clearColor = clearColor ?? componentTheme.clearColor;
    clearSize = clearSize ?? componentTheme.clearSize;
    iconPadding = iconPadding ?? componentTheme.iconPadding;
    clearPadding = clearPadding ?? componentTheme.clearPadding;
    aheadPadding = aheadPadding ?? componentTheme.aheadPadding;
    actionPadding = actionPadding ?? componentTheme.actionPadding;
    hintColor = hintColor ?? componentTheme.hintColor;
    hintSize = hintSize ?? componentTheme.hintSize;
    textSize = textSize ?? componentTheme.textSize;
    textColor = textColor ?? componentTheme.textColor;
  }

  /// 内边距
  EdgeInsets? padding;

  /// 背景颜色
  Color? color;

  /// 内容背景颜色
  Color? backgroundColor;

  /// 输入框高度
  double? height;

  /// 组件宽
  double? width;

  /// 左侧文本内边距
  double? labelPadding;

  /// 左侧文本字体颜色
  Color? labelColor;

  /// 左侧文本字体大小
  double? labelSize;

  /// 左侧图标颜色
  Color? iconColor;

  /// 左侧图标大小
  double? iconSize;

  /// 左侧图标右边距
  double? iconPadding;

  /// 清除按钮大小
  double? clearSize;

  /// 清除按钮颜色
  Color? clearColor;

  /// 清除按钮左边距
  double? clearPadding;

  /// 左组件的右边距
  double? actionPadding;

  /// 操作组件的左边距
  double? aheadPadding;

  /// 输入框文字大小
  double? textSize;

  /// 输入框文字颜色
  Color? textColor;

  /// 提示文字大小
  double? hintSize;

  /// 提示文字颜色
  Color? hintColor;
}
