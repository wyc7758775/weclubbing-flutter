
import 'package:flutter/material.dart';

/// 轮播样式
class DSSwipeTheme{

  /// 激活颜色
  Color? activeColor;

  /// 正常颜色
  Color? normalColor;

  /// 指示器大小
  double? indicatorSize;

  /// 指示器间距
  double? indicatorSpacing;

  /// 指示器离对应边距
  double? indicatorMargin;

  /// 构造
  DSSwipeTheme({
    required this.activeColor,
    required this.normalColor,
    required this.indicatorSize,
    required this.indicatorSpacing,
    required this.indicatorMargin,
  });

  /// 复制
  DSSwipeTheme copyWith({
    Color? activeColor,
    Color? normalColor,
    double? indicatorSize,
    double? indicatorSpacing,
    double? indicatorMargin,
  }) {
    return DSSwipeTheme(
        activeColor: activeColor ?? this.activeColor,
        normalColor: normalColor ?? this.normalColor,
        indicatorSize: indicatorSize ?? this.indicatorSize,
        indicatorSpacing: indicatorSpacing ?? this.indicatorSpacing,
        indicatorMargin: indicatorMargin ?? this.indicatorMargin,);
  }

  /// 合并
  DSSwipeTheme merge(DSSwipeTheme? other) {
    return copyWith(
      activeColor: other?.activeColor,
      normalColor: other?.normalColor,
      indicatorSize: other?.indicatorSize,
      indicatorSpacing: other?.indicatorSpacing,
      indicatorMargin: other?.indicatorMargin,);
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
    "activeColor": activeColor,
    "normalColor": normalColor,
    "indicatorSize": indicatorSize,
    "indicatorSpacing": indicatorSpacing,
    "indicatorMargin": indicatorMargin,
  };

}