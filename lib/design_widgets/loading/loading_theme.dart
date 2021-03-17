import 'package:flutter/material.dart';

/// 设计规范-组件规范-加载规范
class DSLoadingTheme {
  /// 构造
  DSLoadingTheme({
    required this.loadingTextColor,
    required this.loadingTextFontSize,
    required this.loadingColor,
    required this.loadingSize,
    required this.loadingCircularBackgroundColor,
  });

  /// 加载文字颜色
  final Color loadingTextColor;

  /// 加载文字大小
  final double loadingTextFontSize;

  /// 加载颜色
  final Color loadingColor;

  /// 加载大小
  final double loadingSize;

  /// 转圈圈背景颜色
  final Color loadingCircularBackgroundColor;

  /// 复制
  DSLoadingTheme copyWith({
    Color? loadingTextColor,
    double? loadingTextFontSize,
    Color? loadingColor,
    double? loadingSize,
    Color? circularBackgroundColor,
  }) {
    return DSLoadingTheme(
      loadingTextColor: loadingTextColor ?? this.loadingTextColor,
      loadingTextFontSize: loadingTextFontSize ?? this.loadingTextFontSize,
      loadingColor: loadingColor ?? this.loadingColor,
      loadingSize: loadingSize ?? this.loadingSize,
      loadingCircularBackgroundColor:
          circularBackgroundColor ?? this.loadingCircularBackgroundColor,
    );
  }

  /// 合并
  DSLoadingTheme merge(DSLoadingTheme? other) {
    return copyWith(
      loadingTextColor: other?.loadingTextColor,
      loadingTextFontSize: other?.loadingTextFontSize,
      loadingColor: other?.loadingColor,
      loadingSize: other?.loadingSize,
      circularBackgroundColor: other?.loadingCircularBackgroundColor,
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
        "loadingTextColor": loadingTextColor,
        "loadingTextFontSize": loadingTextFontSize,
        "loadingColor": loadingColor,
        "loadingSize": loadingSize,
        "circularBackgroundColor": loadingCircularBackgroundColor,
      };
}
