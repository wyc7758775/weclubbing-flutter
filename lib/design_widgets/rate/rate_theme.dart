import 'package:flutter/material.dart';

/// 设计规范-组件规范-评分规范
class DSRateTheme {
  ///构造
  DSRateTheme({
    this.size,
    this.spacing,
    this.selectedColor,
    this.unSelectedColor,
    this.disableColor,
  });

  ///间距
  double? spacing;

  ///大小
  double? size;

  ///选中颜色
  Color? selectedColor;

  ///未选颜色
  Color? unSelectedColor;

  ///禁用颜色
  Color? disableColor;

  /// 复制
  DSRateTheme copyWith({
    double? size,
    double? spacing,
    Color? selectedColor,
    Color? unSelectedColor,
    Color? disableColor,
  }) {
    return DSRateTheme(
        size: size ?? this.size,
        spacing: spacing ?? this.spacing,
        selectedColor: selectedColor ?? this.selectedColor,
        unSelectedColor: unSelectedColor ?? this.unSelectedColor,
        disableColor: disableColor ?? this.disableColor);
  }

  /// 合并
  DSRateTheme merge(DSRateTheme? other) {
    return copyWith(
        size: other?.size,
        spacing: other?.spacing,
        selectedColor: other?.selectedColor,
        unSelectedColor: other?.unSelectedColor,
        disableColor: other?.disableColor);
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
        "size": size,
        "spacing": spacing,
        "selectedColor": selectedColor,
        "unSelectedColor": unSelectedColor,
      };
}
