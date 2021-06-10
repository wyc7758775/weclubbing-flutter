import 'package:flutter/material.dart';

/// 设计规范-组件规范-滑动单元格规范
class DSSwipeCellTheme {
  /// 构造
  DSSwipeCellTheme({
    required this.swipeCellBackground,
    required this.swipeCellEditingContentWidth,
    required this.swipeCellEditingIconSize,
    required this.swipeCellEditingIconColor,
    required this.swipeCellActionBackground,
    required this.swipeCellActionIconSize,
    required this.swipeCellActionIconColor,
    required this.swipeCellActionTextFontSize,
    required this.swipeCellActionTextColor,
  });

  /// 背景颜色
  final Color swipeCellBackground;

  /// 编辑内容偏移（宽度）
  final double swipeCellEditingContentWidth;

  /// 编辑内容图标大小
  final double swipeCellEditingIconSize;

  /// 编辑内容图标颜色
  final Color swipeCellEditingIconColor;

  /// 按钮背景颜色
  final Color swipeCellActionBackground;

  /// 按钮图标大小
  final double swipeCellActionIconSize;

  /// 按钮图标颜色
  final Color swipeCellActionIconColor;

  /// 按钮文字大小
  final double swipeCellActionTextFontSize;

  /// 按钮文字颜色
  final Color swipeCellActionTextColor;

  /// 复制
  DSSwipeCellTheme copyWith({
    Color? swipeCellBackground,
    double? swipeCellEditingContentWidth,
    double? swipeCellEditingIconSize,
    Color? swipeCellEditingIconColor,
    Color? swipeCellActionBackground,
    double? swipeCellActionIconSize,
    Color? swipeCellActionIconColor,
    double? swipeCellActionTextFontSize,
    Color? swipeCellActionTextColor,
  }) {
    return DSSwipeCellTheme(
      swipeCellBackground: swipeCellBackground ?? this.swipeCellBackground,
      swipeCellEditingContentWidth:
          swipeCellEditingContentWidth ?? this.swipeCellEditingContentWidth,
      swipeCellEditingIconSize:
          swipeCellEditingIconSize ?? this.swipeCellEditingIconSize,
      swipeCellEditingIconColor:
          swipeCellEditingIconColor ?? this.swipeCellEditingIconColor,
      swipeCellActionBackground:
          swipeCellActionBackground ?? this.swipeCellActionBackground,
      swipeCellActionIconSize:
          swipeCellActionIconSize ?? this.swipeCellActionIconSize,
      swipeCellActionIconColor:
          swipeCellActionIconColor ?? this.swipeCellActionIconColor,
      swipeCellActionTextFontSize:
          swipeCellActionTextFontSize ?? this.swipeCellActionTextFontSize,
      swipeCellActionTextColor:
          swipeCellActionTextColor ?? this.swipeCellActionTextColor,
    );
  }

  /// 合并
  DSSwipeCellTheme merge(DSSwipeCellTheme? other) {
    return copyWith(
      swipeCellBackground: other?.swipeCellBackground,
      swipeCellEditingContentWidth: other?.swipeCellEditingContentWidth,
      swipeCellEditingIconSize: other?.swipeCellEditingIconSize,
      swipeCellEditingIconColor: other?.swipeCellEditingIconColor,
      swipeCellActionBackground: other?.swipeCellActionBackground,
      swipeCellActionIconSize: other?.swipeCellActionIconSize,
      swipeCellActionIconColor: other?.swipeCellActionIconColor,
      swipeCellActionTextFontSize: other?.swipeCellActionTextFontSize,
      swipeCellActionTextColor: other?.swipeCellActionTextColor,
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
        "swipeCellBackground": swipeCellBackground,
        "swipeCellEditingContentWidth": swipeCellEditingContentWidth,
        "swipeCellEditingIconSize": swipeCellEditingIconSize,
        "swipeCellEditingIconColor": swipeCellEditingIconColor,
        "swipeCellActionBackground": swipeCellActionBackground,
        "swipeCellActionIconSize": swipeCellActionIconSize,
        "swipeCellActionIconColor": swipeCellActionIconColor,
        "swipeCellActionTextFontSize": swipeCellActionTextFontSize,
        "swipeCellActionTextColor": swipeCellActionTextColor,
      };
}
