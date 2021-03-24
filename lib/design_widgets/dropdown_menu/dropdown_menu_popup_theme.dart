import 'package:flutter/material.dart';

/// 设计规范-组件规范-滑块规范
class DSDropdownMenuPopupTheme {
  /// 构造
  DSDropdownMenuPopupTheme({
    required this.iconSize,
    required this.iconSelectedColor,
    required this.iconColor,
    required this.labelColor,
    required this.labelSize,
    required this.labelSelectedColor,
    required this.spacing,
  });

  /// icon
  double? iconSize;

  /// 选中 icon 颜色
  Color? iconSelectedColor;

  /// 正常 icon 颜色
  Color? iconColor;

  /// 文字大小
  double? labelSize;

  /// 选中文字颜色
  Color? labelSelectedColor;

  /// 正常文字颜色
  Color? labelColor;

  /// 图标文字间距
  double? spacing;

  /// 复制
  DSDropdownMenuPopupTheme copyWith({
    double? iconSize,
    Color? iconSelectedColor,
    Color? iconColor,
    double? labelSize,
    Color? labelSelectedColor,
    Color? labelColor,
    double? spacing,
  }) {
    return DSDropdownMenuPopupTheme(
        iconSize: iconSize ?? this.iconSize,
        iconSelectedColor: iconSelectedColor ?? this.iconSelectedColor,
        iconColor: iconColor ?? this.iconColor,
        labelColor: labelColor ?? this.labelColor,
        labelSize: labelSize ?? this.labelSize,
        labelSelectedColor: labelSelectedColor ?? this.labelSelectedColor,
        spacing: spacing ?? this.spacing,);
  }

  /// 合并
  DSDropdownMenuPopupTheme merge(DSDropdownMenuPopupTheme? other) {
    return copyWith(
      iconSize: other?.iconSize,
      iconSelectedColor: other?.iconSelectedColor,
      iconColor: other?.iconColor,
      labelColor: other?.labelColor,
      labelSize: other?.labelSize,
      labelSelectedColor: other?.labelSelectedColor,
      spacing: other?.spacing,);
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
    "iconSelectedColor": iconSelectedColor,
    "iconColor": iconColor,
    "labelColor": labelColor,
    "labelSize": labelSize,
    "labelSelectedColor": labelSelectedColor,
    "spacing": spacing,
  };
}
