import 'package:flutter/material.dart';

/// 设计规范-组件规范-下拉菜单规范
class DSDropdownHeaderTheme {
  /// 构造
  DSDropdownHeaderTheme({
    required this.iconSize,
    required this.iconSelectedColor,
    required this.iconColor,
    required this.labelColor,
    required this.labelSize,
    required this.labelSelectedColor,
    required this.spacing,
    required this.dividerHeight,
    required this.dividerWidth,
    required this.dividerColor,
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

  /// 分割线颜色
  Color? dividerColor;

  ///分割线宽
  double? dividerWidth;

  ///分割线高
  double? dividerHeight;

  /// 复制
  DSDropdownHeaderTheme copyWith(
      {double? iconSize,
      Color? iconSelectedColor,
      Color? iconColor,
      double? labelSize,
      Color? labelSelectedColor,
      Color? labelColor,
      double? spacing,
      Color? dividerColor,
      double? dividerWidth,
      double? dividerHeight}) {
    return DSDropdownHeaderTheme(
      iconSize: iconSize ?? this.iconSize,
      iconSelectedColor: iconSelectedColor ?? this.iconSelectedColor,
      iconColor: iconColor ?? this.iconColor,
      labelColor: labelColor ?? this.labelColor,
      labelSize: labelSize ?? this.labelSize,
      labelSelectedColor: labelSelectedColor ?? this.labelSelectedColor,
      spacing: spacing ?? this.spacing,
      dividerColor: dividerColor ?? this.dividerColor,
      dividerWidth: dividerWidth ?? this.dividerWidth,
      dividerHeight: dividerHeight ?? this.dividerHeight,
    );
  }

  /// 合并
  DSDropdownHeaderTheme merge(DSDropdownHeaderTheme? other) {
    return copyWith(
      iconSize: other?.iconSize,
      iconSelectedColor: other?.iconSelectedColor,
      iconColor: other?.iconColor,
      labelColor: other?.labelColor,
      labelSize: other?.labelSize,
      labelSelectedColor: other?.labelSelectedColor,
      spacing: other?.spacing,
      dividerColor: other?.dividerColor,
      dividerWidth: other?.dividerWidth,
      dividerHeight: other?.dividerHeight,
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
        "iconSize": iconSize,
        "iconSelectedColor": iconSelectedColor,
        "iconColor": iconColor,
        "labelColor": labelColor,
        "labelSize": labelSize,
        "labelSelectedColor": labelSelectedColor,
        "spacing": spacing,
        "dividerColor": dividerColor,
        "dividerWidth": dividerWidth,
        "dividerHeight": dividerHeight,
      };
}
