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

  /// 清除按钮大小
  final double? clearSize;

  /// 清除按钮颜色
  final Color? clearColor;

  /// 复制
  DSSearchTheme copyWith(
      {double? padding,
      Color? color,
      Color? backgroundColor,
      double? height,
      double? labelPadding,
      Color? labelColor,
      double? labelSize,
      Color? iconColor,
      double? iconSize,
      double? clearSize,
      Color? clearColor}) {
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
    );
  }

  /// 合并
  DSSearchTheme merge(DSSearchTheme? other) {
    return copyWith(
      padding: other?.padding,
      color: color ?? other?.color,
      backgroundColor: backgroundColor ?? other?.backgroundColor,
      height: height ?? other?.height,
      labelPadding: labelPadding ?? other?.labelPadding,
      labelColor: labelColor ?? other?.labelColor,
      labelSize: labelSize ?? other?.labelSize,
      iconColor: iconColor ?? other?.iconColor,
      iconSize: iconSize ?? other?.iconSize,
      clearSize: clearSize ?? other?.clearSize,
      clearColor: clearColor ?? other?.clearColor,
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
      };
}
