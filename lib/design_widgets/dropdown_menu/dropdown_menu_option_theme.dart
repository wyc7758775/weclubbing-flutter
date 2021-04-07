import 'package:flutter/material.dart';

/// 设计规范-组件规范-下拉菜单选项规范
class DSDropdownMenuOptionTheme {
  /// 构造
  DSDropdownMenuOptionTheme({
    required this.iconSize,
    required this.iconColor,
    required this.labelSize,
    required this.labelColor,
    required this.labelSelectedColor,
    required this.dividerColor,
    required this.dividerHeight,
    required this.backgroundColor,
  });

  /// icon
  double? iconSize;

  /// icon 颜色
  Color? iconColor;

  /// 文字大小
  double? labelSize;

  /// 选中文字颜色
  Color? labelSelectedColor;

  /// 正常文字颜色
  Color? labelColor;

  /// 分割线颜色
  Color? dividerColor;

  /// 分割线高
  double? dividerHeight;

  /// 背景颜色
  Color? backgroundColor;

  /// 复制
  DSDropdownMenuOptionTheme copyWith({
    double? iconSize,
    Color? iconColor,
    double? labelSize,
    Color? labelSelectedColor,
    Color? labelColor,
    Color? dividerColor,
    double? dividerHeight,
    Color? backgroundColor,
  }) {
    return DSDropdownMenuOptionTheme(
        iconSize: iconSize ?? this.iconSize,
        iconColor: iconColor ?? this.iconColor,
        labelColor: labelColor ?? this.labelColor,
        labelSize: labelSize ?? this.labelSize,
        labelSelectedColor: labelSelectedColor ?? this.labelSelectedColor,
        dividerColor: dividerColor ?? this.dividerColor,
        dividerHeight: dividerHeight ?? this.dividerHeight,
        backgroundColor: backgroundColor ?? this.backgroundColor);
  }

  /// 合并
  DSDropdownMenuOptionTheme merge(DSDropdownMenuOptionTheme? other) {
    return copyWith(
        iconSize: other?.iconSize,
        iconColor: other?.iconColor,
        labelColor: other?.labelColor,
        labelSize: other?.labelSize,
        labelSelectedColor: other?.labelSelectedColor,
        dividerColor: other?.dividerColor,
        dividerHeight: other?.dividerHeight,
        backgroundColor: other?.backgroundColor);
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
        "iconSize": iconSize,
        "iconColor": iconColor,
        "labelColor": labelColor,
        "labelSize": labelSize,
        "labelSelectedColor": labelSelectedColor,
        "dividerColor": dividerColor,
        "dividerHeight": dividerHeight,
        "backgroundColor": backgroundColor,
      };
}
