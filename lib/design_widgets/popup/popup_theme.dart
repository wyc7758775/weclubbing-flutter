import 'package:flutter/material.dart';

/// 设计规范-组件规范-评分规范
class DSPopupTheme {
  ///构造
  DSPopupTheme({
    required this.iconSize,
    required this.iconColor,
    required this.backgroundColor,
    required this.borderRadio,
  });

  ///图标大小
  double? iconSize;

  ///图标颜色
  Color? iconColor;

  ///外层背景颜色
  Color? backgroundColor;

  ///外层圆角
  double? borderRadio;

  /// 复制
  DSPopupTheme copyWith(
      {double? iconSize,
      Color? iconColor,
      Color? backgroundColor,
      double? borderRadio}) {
    return DSPopupTheme(
        iconSize: iconSize ?? this.iconSize,
        iconColor: iconColor ?? this.iconColor,
        backgroundColor: backgroundColor ?? this.backgroundColor,
        borderRadio: borderRadio ?? this.borderRadio);
  }

  /// 合并
  DSPopupTheme merge(DSPopupTheme? other) {
    return copyWith(
      iconColor: other?.iconColor,
      backgroundColor: other?.backgroundColor,
      borderRadio: other?.borderRadio,
      iconSize: other?.iconSize,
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
        "iconColor": iconColor,
        "backgroundColor": backgroundColor,
        "borderRadio": borderRadio
      };
}
