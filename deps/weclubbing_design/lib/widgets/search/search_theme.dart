import 'package:flutter/material.dart';

/// 设计规范-组件规范-搜索规范
class DSSearchTheme {
  /// 构造
  DSSearchTheme({
    this.padding,
    this.color,
    this.backgroundColor,
    this.height,
    this.labelPadding,
    this.labelColor,
    this.labelSize,
    this.iconColor,
    this.iconSize,
    this.clearSize,
    this.clearColor,
    this.clearPadding,
    this.iconPadding,
    this.aheadPadding,
    this.actionPadding,
    this.textColor,
    this.textSize,
    this.hintColor,
    this.hintSize,
  });

  /// 内边距
  final double? padding;

  /// 背景颜色
  final Color? color;

  /// 内容背景颜色
  final Color? backgroundColor;

  /// 输入框高度
  final double? height;

  /// 左侧文本内边距
  final double? labelPadding;

  /// 左侧文本字体颜色
  final Color? labelColor;

  /// 左侧文本字体大小
  final double? labelSize;

  /// 左侧图标颜色
  final Color? iconColor;

  /// 左侧图标大小
  final double? iconSize;

  /// 左侧图标右边距
  double? iconPadding;

  /// 清除按钮大小
  final double? clearSize;

  /// 清除按钮颜色
  final Color? clearColor;

  /// 清除按钮左边距
  final double? clearPadding;

  /// 操作按钮左边距
  final double? actionPadding;

  /// 左侧组件右边距
  final double? aheadPadding;

  /// 输入框文字大小
  final double? textSize;

  /// 输入框文字颜色
  final Color? textColor;

  /// 提示文字大小
  final double? hintSize;

  /// 提示文字颜色
  final Color? hintColor;

  /// 复制
  DSSearchTheme copyWith({
    double? padding,
    Color? color,
    Color? backgroundColor,
    double? height,
    double? labelPadding,
    Color? labelColor,
    double? labelSize,
    Color? iconColor,
    double? iconSize,
    double? clearSize,
    Color? clearColor,
    double? iconPadding,
    double? clearPadding,
    double? aheadPadding,
    double? actionPadding,
    double? textSize,
    Color? textColor,
    double? hintSize,
    Color? hintColor,
  }) {
    return DSSearchTheme(
      padding: padding ?? this.padding,
      color: color ?? this.color,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      height: height ?? this.height,
      labelPadding: labelPadding ?? this.labelPadding,
      labelColor: labelColor ?? this.labelColor,
      labelSize: labelSize ?? this.labelSize,
      iconColor: iconColor ?? this.iconColor,
      iconSize: iconSize ?? this.iconSize,
      clearSize: clearSize ?? this.clearSize,
      clearColor: clearColor ?? this.clearColor,
      iconPadding: iconPadding ?? this.iconPadding,
      clearPadding: clearPadding ?? this.clearPadding,
      aheadPadding: aheadPadding ?? this.aheadPadding,
      actionPadding: actionPadding ?? this.actionPadding,
      textSize: textSize ?? this.textSize,
      textColor: textColor ?? this.textColor,
      hintColor: hintColor ?? this.hintColor,
      hintSize: hintSize ?? this.hintSize,
    );
  }

  /// 合并
  DSSearchTheme merge(DSSearchTheme? other) {
    return copyWith(
      padding: other?.padding,
      color: other?.color,
      backgroundColor: other?.backgroundColor,
      height: other?.height,
      labelPadding: other?.labelPadding,
      labelColor: other?.labelColor,
      labelSize: other?.labelSize,
      iconColor: other?.iconColor,
      iconSize: other?.iconSize,
      clearSize: other?.clearSize,
      clearColor: other?.clearColor,
      iconPadding: other?.iconPadding,
      clearPadding: other?.clearPadding,
      aheadPadding: other?.aheadPadding,
      actionPadding: other?.actionPadding,
      textSize: other?.textSize,
      textColor: other?.textColor,
      hintColor: other?.hintColor,
      hintSize: other?.hintSize,
    );
  }

  /// 属性值
  T? keyValue<T>(String key) {
    final map = toMap();
    if (map.containsKey(key) && map[key] is T) {
      return map[key] as T;
    }
    return null;
  }

  /// 序列化
  Map<String, dynamic> toMap() => <String, dynamic>{
        "padding": padding,
        "color": color,
        "backgroundColor": backgroundColor,
        "height": height,
        "labelPadding": labelPadding,
        "labelColor": labelColor,
        "labelSize": labelSize,
        "iconColor": iconColor,
        "iconSize": iconSize,
        "clearSize": clearSize,
        "clearColor": clearColor,
        "clearPadding": clearPadding,
        "iconPadding": iconPadding,
        "aheadPadding": aheadPadding,
        "actionPadding": actionPadding,
        "textSize": textSize,
        "textColor": textColor,
        "hintSize": hintSize,
        "hintColor": hintColor,
      };
}
