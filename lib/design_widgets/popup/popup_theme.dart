import 'package:flutter/material.dart';

/// 设计规范-组件规范-评分规范
class DSPopupTheme {
  ///构造
  DSPopupTheme({
    this.iconSize,
    this.iconColor,
    this.backgroundColor,
    this.borderRadio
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
  DSPopupTheme copyWith({
    double? iconSize,
  }) {
    return DSPopupTheme(
        iconSize: iconSize ?? this.iconSize,);
  }

  /// 合并
  DSPopupTheme merge(DSPopupTheme? other) {
    return copyWith(
        iconSize: other?.iconSize,);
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
  };
}
