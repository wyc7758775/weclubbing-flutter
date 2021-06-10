import 'package:flutter/material.dart';

/// 设计规范-组件规范-滑块规范
class DSSliderTheme {
  /// 构造
  DSSliderTheme({
    required this.barHeight,
    required this.activeColor,
    required this.inActiveColor,
    required this.labelColor,
    required this.labelSize,
    required this.sliderColor,
    required this.sliderSize,
    required this.disableColor,
  });

  /// 进度条高度
  double barHeight;

  /// 进度条前景色
  Color? activeColor;

  /// 进度条背景色
  Color? inActiveColor;

  ///进度文字颜色
  Color labelColor;

  ///进度文字大小
  double labelSize;

  ///滑块颜色
  Color sliderColor;

  ///滑块大小
  double sliderSize;

  ///禁用颜色
  Color disableColor;

  /// 复制
  DSSliderTheme copyWith({
    double? barHeight,
    Color? activeColor,
    Color? inActiveColor,
    Color? labelColor,
    double? labelSize,
    Color? sliderColor,
    double? sliderSize,
    Color? disableColor,
  }) {
    return DSSliderTheme(
        barHeight: barHeight ?? this.barHeight,
        activeColor: activeColor ?? this.activeColor,
        inActiveColor: inActiveColor ?? this.inActiveColor,
        labelColor: labelColor ?? this.labelColor,
        labelSize: labelSize ?? this.labelSize,
        sliderColor: sliderColor ?? this.sliderColor,
        sliderSize: sliderSize ?? this.sliderSize,
        disableColor: disableColor ?? this.disableColor);
  }

  /// 合并
  DSSliderTheme merge(DSSliderTheme? other) {
    return copyWith(
        barHeight: other?.barHeight,
        activeColor: other?.activeColor,
        inActiveColor: other?.inActiveColor,
        labelColor: other?.labelColor,
        labelSize: other?.labelSize,
        sliderColor: other?.sliderColor,
        sliderSize: other?.sliderSize,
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
        "barHeight": barHeight,
        "activeColor": activeColor,
        "inActiveColor": inActiveColor,
        "labelColor": labelColor,
        "labelSize": labelSize,
        "sliderColor": sliderColor,
        "sliderSize": sliderSize,
      };
}
