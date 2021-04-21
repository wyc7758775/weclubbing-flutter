import 'package:flutter/material.dart';

/// 消息通知主题
class DSNoticeBarTheme {
  /// 文字颜色
  Color? color;

  /// 背景颜色
  Color? backgroundColor;

  /// 文字大小
  double? fontSize;

  /// 高
  double? height;

  /// icon大小
  double? iconSize;

  /// 间隙
  double? spacing;

  /// 构造
  DSNoticeBarTheme({
    required this.color,
    required this.backgroundColor,
    required this.fontSize,
    required this.height,
    required this.iconSize,
    required this.spacing,
  });

  /// 复制
  DSNoticeBarTheme copyWith({
    Color? color,
    Color? backgroundColor,
    double? fontSize,
    double? height,
    double? iconSize,
    double? spacing,
  }) {
    return DSNoticeBarTheme(
      color: color ?? this.color,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      fontSize: fontSize ?? this.fontSize,
      height: height ?? this.height,
      iconSize: iconSize ?? this.iconSize,
        spacing: spacing ?? this.spacing,
    );
  }

  /// 合并
  DSNoticeBarTheme merge(DSNoticeBarTheme? other) {
    return copyWith(
      color: other?.color,
      backgroundColor: other?.backgroundColor,
      fontSize: other?.fontSize,
      height: other?.height,
      iconSize: other?.iconSize,
        spacing: other?.spacing,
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
        "color": color,
        "backgroundColor": backgroundColor,
        "fontSize": fontSize,
        "height": height,
        "iconSize": iconSize,
        "spacing": spacing,
      };
}
