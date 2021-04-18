import 'package:flutter/material.dart';

/// 设计规范-组件规范-滑块规范
class DSProgressTheme {
  /// 构造
  DSProgressTheme({
    required this.strokeWidth,
    required this.color,
    required this.trackColor,
    required this.labelColor,
    required this.labelSize,
    required this.labelBackgroundColor,
    required this.disableColor,
    required this.progressWidth,
    required this.progressHeight,
  });

  /// 进度条粗细
  double? strokeWidth;

  /// 进度条颜色
  Color? color;

  /// 进度条轨道颜色
  Color? trackColor;

  /// 进度文字颜色
  Color? labelColor;

  ///进度文字大小
  double? labelSize;

  /// 进度文字背景颜色
  Color? labelBackgroundColor;

  /// 禁用颜色
  Color? disableColor;

  /// 进度背景宽
  double? progressWidth;

  /// 进度背景高
  double? progressHeight;

  /// 复制
  DSProgressTheme copyWith({
    double? strokeWidth,
    Color? color,
    Color? trackColor,
    Color? labelColor,
    double? labelSize,
    Color? labelBackgroundColor,
    Color? disableColor,
    double? progressWidth,
    double? progressHeight,
  }) {
    return DSProgressTheme(
        strokeWidth: strokeWidth ?? this.strokeWidth,
        color: color ?? this.color,
        trackColor: trackColor ?? this.trackColor,
        labelColor: labelColor ?? this.labelColor,
        labelSize: labelSize ?? this.labelSize,
        labelBackgroundColor: labelBackgroundColor ?? this.labelBackgroundColor,
        disableColor: disableColor ?? this.disableColor,
        progressWidth: progressWidth ?? this.progressWidth,
        progressHeight: progressHeight ?? this.progressHeight);
  }

  /// 合并
  DSProgressTheme merge(DSProgressTheme? other) {
    return copyWith(
      strokeWidth: other?.strokeWidth,
      color: other?.color,
      trackColor: other?.trackColor,
      labelColor: other?.labelColor,
      labelSize: other?.labelSize,
      labelBackgroundColor: other?.labelBackgroundColor,
      disableColor: other?.disableColor,
      progressWidth: other?.progressWidth,
      progressHeight: other?.progressHeight,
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
        "strokeWidth": strokeWidth,
        "color": color,
        "trackColor": trackColor,
        "labelColor": labelColor,
        "labelSize": labelSize,
        "labelBackgroundColor": labelBackgroundColor,
        "disableColor": disableColor,
        "progressWidth": progressWidth,
        "progressHeight": progressHeight,
      };
}
