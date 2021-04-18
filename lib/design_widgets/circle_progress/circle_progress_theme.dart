import 'package:flutter/material.dart';

/// 环形进度条主题
class DSCircleProgressTheme {
  ///
  DSCircleProgressTheme({
    required this.size,
    required this.color,
    required this.layerColor,
    required this.strokeWidth,
    required this.labelColor,
    required this.labelSize,
  });

  /// 组件大小
  double? size;

  /// 环形颜色
  Color? color;

  /// 轨道颜色
  Color? layerColor;

  /// 环形进度条宽
  double? strokeWidth;

  /// 进度文字颜色
  Color? labelColor;

  ///进度文字大小
  double? labelSize;

  /// 复制
  DSCircleProgressTheme copyWith({
    double? size,
    Color? color,
    Color? layerColor,
    double? strokeWidth,
    Color? labelColor,
    double? labelSize,
  }) {
    return DSCircleProgressTheme(
      size: size ?? this.size,
      color: color ?? this.color,
      layerColor: layerColor ?? this.layerColor,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      labelColor: labelColor ?? this.labelColor,
      labelSize: labelSize ?? this.labelSize,
    );
  }

  /// 合并
  DSCircleProgressTheme merge(DSCircleProgressTheme? other) {
    return copyWith(
      size: other?.size,
      color: other?.color,
      layerColor: other?.layerColor,
      strokeWidth: other?.strokeWidth,
      labelColor: other?.labelColor,
      labelSize: other?.labelSize,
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
        "size": size,
        "color": color,
        "layerColor": layerColor,
        "strokeWidth": strokeWidth,
        "labelSize": labelSize,
        "labelColor": labelColor,
      };
}
