import 'package:flutter/material.dart';

/// 设计规范-组件规范-宫格规范
class DSGridTheme {
  /// 构造
  DSGridTheme({
    required this.gridItemHeight,
    required this.gridItemContentPaddingHorizontal,
    required this.gridItemContentPaddingVertical,
    required this.gridItemContentBackgroundColor,
    required this.gridItemContentActiveColor,
    required this.gridItemIconSize,
    required this.gridItemTextColor,
    required this.gridItemTextFontSize,
  });

  /// 宫格 item 高
  final double gridItemHeight;

  /// 宫格横向内边距
  final double gridItemContentPaddingHorizontal;

  /// 宫格纵向内边距
  final double gridItemContentPaddingVertical;

  /// 宫格背景颜色
  final Color gridItemContentBackgroundColor;

  /// 宫格高亮颜色
  final Color gridItemContentActiveColor;

  /// 宫格图标大小
  final double gridItemIconSize;

  /// 宫格字体颜色
  final Color gridItemTextColor;

  /// 宫格字体大小
  final double gridItemTextFontSize;

  /// 复制
  DSGridTheme copyWith({
    double? gridItemHeight,
    double? gridItemContentPaddingHorizontal,
    double? gridItemContentPaddingVertical,
    Color? gridItemContentBackgroundColor,
    Color? gridItemContentActiveColor,
    double? gridItemIconSize,
    Color? gridItemTextColor,
    double? gridItemTextFontSize,
  }) {
    return DSGridTheme(
      gridItemHeight: gridItemHeight ?? this.gridItemHeight,
      gridItemContentPaddingHorizontal: gridItemContentPaddingHorizontal ??
          this.gridItemContentPaddingHorizontal,
      gridItemContentPaddingVertical:
          gridItemContentPaddingVertical ?? this.gridItemContentPaddingVertical,
      gridItemContentBackgroundColor:
          gridItemContentBackgroundColor ?? this.gridItemContentBackgroundColor,
      gridItemContentActiveColor:
          gridItemContentActiveColor ?? this.gridItemContentActiveColor,
      gridItemIconSize: gridItemIconSize ?? this.gridItemIconSize,
      gridItemTextColor: gridItemTextColor ?? this.gridItemTextColor,
      gridItemTextFontSize: gridItemTextFontSize ?? this.gridItemTextFontSize,
    );
  }

  /// 合并
  DSGridTheme merge(DSGridTheme? other) {
    return copyWith(
      gridItemHeight: other?.gridItemHeight,
      gridItemContentPaddingHorizontal: other?.gridItemContentPaddingHorizontal,
      gridItemContentPaddingVertical: other?.gridItemContentPaddingVertical,
      gridItemContentBackgroundColor: other?.gridItemContentBackgroundColor,
      gridItemContentActiveColor: other?.gridItemContentActiveColor,
      gridItemIconSize: other?.gridItemIconSize,
      gridItemTextColor: other?.gridItemTextColor,
      gridItemTextFontSize: other?.gridItemTextFontSize,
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
        "gridItemHeight": gridItemHeight,
        "gridItemContentPaddingHorizontal": gridItemContentPaddingHorizontal,
        "gridItemContentPaddingVertical": gridItemContentPaddingVertical,
        "gridItemContentBackgroundColor": gridItemContentBackgroundColor,
        "gridItemContentActiveColor": gridItemContentActiveColor,
        "gridItemIconSize": gridItemIconSize,
        "gridItemTextColor": gridItemTextColor,
        "gridItemTextFontSize": gridItemTextFontSize,
      };
}
