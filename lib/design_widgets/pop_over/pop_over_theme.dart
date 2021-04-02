import 'package:flutter/material.dart';
import 'pop_over.dart';

///气泡主题
class DSPopOverTheme {
  ///
  DSPopOverTheme({
    required this.arrowSize,
    required this.arrowAngle,
    required this.radius,
    required this.color,
    required this.borderColor,
    required this.borderWidth,
    required this.style,
    required this.padding,
    required this.position,
    required this.colorTheme,
  });

  /// 尖角高度
  double? arrowSize;

  /// 尖角角度
  double? arrowAngle;

  /// 圆角半径
  double? radius;

  /// 颜色
  Color? color;

  /// 边框颜色
  Color? borderColor;

  /// 边框宽度
  double? borderWidth;

  /// 填充样式
  PaintingStyle? style;

  /// 子 Widget 与起泡间距
  double? padding;

  /// 位置
  DSPopOverArrowPosition? position;

  /// 风格
  DSPopOverColorTheme? colorTheme;

  /// 复制
  DSPopOverTheme copyWith(
      {double? arrowSize,
      double? arrowAngle,
      double? radius,
      Color? color,
      Color? borderColor,
      double? borderWidth,
      PaintingStyle? style,
      double? padding,
      DSPopOverArrowPosition? position,
      DSPopOverColorTheme? colorTheme}) {
    return DSPopOverTheme(
        arrowSize: arrowSize ?? this.arrowSize,
        arrowAngle: arrowAngle ?? this.arrowAngle,
        radius: radius ?? this.radius,
        color: color ?? this.color,
        borderColor: borderColor ?? this.borderColor,
        borderWidth: borderWidth ?? this.borderWidth,
        style: style ?? this.style,
        padding: padding ?? this.padding,
        position: position ?? this.position,
        colorTheme: colorTheme ?? this.colorTheme);
  }

  /// 合并
  DSPopOverTheme merge(DSPopOverTheme? other) {
    return copyWith(
      arrowSize: other?.arrowSize,
      arrowAngle: other?.arrowAngle,
      radius: other?.radius,
      color: other?.color,
      borderColor: other?.borderColor,
      borderWidth: other?.borderWidth,
      style: other?.style,
      padding: other?.padding,
      position: other?.position,
      colorTheme: other?.colorTheme,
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
        "arrowSize": arrowSize,
        "arrowAngle": arrowAngle,
        "radius": radius,
        "color": color,
        "borderColor": borderColor,
        "borderWidth": borderWidth,
        "style": style,
        "padding": padding,
        "position": position,
        "colorTheme": colorTheme,
      };
}
