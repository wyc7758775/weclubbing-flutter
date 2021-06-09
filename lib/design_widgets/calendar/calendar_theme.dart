import 'package:flutter/material.dart';

/// 消息通知主题
class DSCalendarTheme {
  /// 日文字大小
  double? dayFontSize;

  /// 日文字颜色
  Color? dayFontColor;

  /// 标题文字颜色
  Color? titleFontColor;

  /// 标题文字大小
  double? titleFontSize;

  /// 已选背景颜色
  Color? selectColor;

  /// 水印文字大小
  double? markFontSize;

  /// 水印文字颜色
  Color? markFontColor;

  /// weekBar 文字大小
  double? weekBarFontSize;

  /// weekBar 文字颜色
  Color? weekBarFontColor;

  /// 标题高
  double? titleHeight;

  /// 构造
  DSCalendarTheme({
    required this.dayFontColor,
    required this.dayFontSize,
    required this.titleFontColor,
    required this.titleFontSize,
    required this.selectColor,
    required this.markFontColor,
    required this.markFontSize,
    required this.weekBarFontColor,
    required this.weekBarFontSize,
    required this.titleHeight,
  });

  /// 复制
  DSCalendarTheme copyWith({
    double? dayFontSize,
    Color? dayFontColor,
    Color? titleFontColor,
    double? titleFontSize,
    Color? selectColor,
    double? markFontSize,
    Color? markFontColor,
    double? weekBarFontSize,
    Color? weekBarFontColor,
    double? titleHeight,
  }) {
    return DSCalendarTheme(
      dayFontSize: dayFontSize ?? this.dayFontSize,
      dayFontColor: dayFontColor ?? this.dayFontColor,
      titleFontColor: titleFontColor ?? this.titleFontColor,
      titleFontSize: titleFontSize ?? this.titleFontSize,
      selectColor: selectColor ?? this.selectColor,
      markFontSize: markFontSize ?? this.markFontSize,
      markFontColor: markFontColor ?? this.markFontColor,
      weekBarFontSize: weekBarFontSize ?? this.weekBarFontSize,
      weekBarFontColor: weekBarFontColor ?? this.weekBarFontColor,
        titleHeight: titleHeight ?? this.titleHeight,
    );
  }

  /// 合并
  DSCalendarTheme merge(DSCalendarTheme? other) {
    return copyWith(
      dayFontSize: other?.dayFontSize,
      dayFontColor: other?.dayFontColor,
      titleFontColor: other?.titleFontColor,
      titleFontSize: other?.titleFontSize,
      selectColor: other?.selectColor,
      markFontSize: other?.markFontSize,
      markFontColor: other?.markFontColor,
      weekBarFontSize: other?.weekBarFontSize,
      weekBarFontColor: other?.weekBarFontColor,
        titleHeight: other?.titleHeight,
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
        "dayFontSize": dayFontSize,
        "dayFontColor": dayFontColor,
        "titleFontColor": titleFontColor,
        "titleFontSize": titleFontSize,
        "selectColor": selectColor,
        "markFontSize": markFontSize,
        "markFontColor": markFontColor,
        "weekBarFontSize": weekBarFontSize,
        "weekBarFontColor": weekBarFontColor,
        "titleHeight":titleHeight,
      };
}
