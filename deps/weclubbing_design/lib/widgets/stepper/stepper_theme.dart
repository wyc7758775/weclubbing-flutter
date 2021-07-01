import 'package:flutter/material.dart';

/// 步进器
class DSStepperTheme {
  /// 按钮及文字背景颜色
  Color? color;

  /// 文字大小
  double? fontSize;

  /// 按钮宽
  double? buttonWidth;

  /// 按钮高
  double? buttonHeight;

  /// 文字宽
  double? contentWidth;

  /// 文字高
  double? contentHeight;

  /// 边距
  double? spacing;

  /// 圆角
  double? borderRadius;

  /// 禁用颜色
  Color? disableColor;

  /// 禁用文字颜色
  Color? disableLabelColor;

  /// 按钮文字颜色
  Color? labelColor;

  /// 构造
  DSStepperTheme({
    required this.color,
    required this.fontSize,
    required this.buttonWidth,
    required this.buttonHeight,
    required this.contentWidth,
    required this.contentHeight,
    required this.spacing,
    required this.borderRadius,
    required this.disableColor,
    required this.disableLabelColor,
    required this.labelColor,
  });

  /// 默认的
  DSStepperTheme.defaults({
    this.color = Colors.blue,
    this.fontSize = 20.0,
    this.buttonWidth = 50.0,
    this.buttonHeight = 50.0,
    this.borderRadius = 5.0,
    this.spacing = 10.0,
    this.labelColor = Colors.red,
    this.disableColor = Colors.black26,
    this.disableLabelColor = Colors.black26,
    this.contentHeight = 50.0,
    this.contentWidth = 50.0,
  });

  /// 复制
  DSStepperTheme copyWith({
    Color? color,
    double? fontSize,
    double? buttonWidth,
    double? buttonHeight,
    double? contentWidth,
    double? contentHeight,
    double? spacing,
    double? borderRadius,
    Color? disableColor,
    Color? disableLabelColor,
    Color? labelColor,
  }) {
    return DSStepperTheme(
      color: color ?? this.color,
      fontSize: fontSize ?? this.fontSize,
      buttonWidth: buttonWidth ?? this.buttonWidth,
      buttonHeight: buttonHeight ?? this.buttonHeight,
      contentWidth: contentWidth ?? this.contentWidth,
      contentHeight: contentHeight ?? this.contentHeight,
      spacing: spacing ?? this.spacing,
      borderRadius: borderRadius ?? this.borderRadius,
      disableColor: disableColor ?? this.disableColor,
      disableLabelColor: disableLabelColor ?? this.disableLabelColor,
      labelColor: labelColor ?? this.labelColor,
    );
  }

  /// 合并
  DSStepperTheme merge(DSStepperTheme? other) {
    return copyWith(
      color: other?.color,
      fontSize: other?.fontSize,
      buttonWidth: other?.buttonWidth,
      buttonHeight: other?.buttonHeight,
      contentWidth: other?.contentWidth,
      contentHeight: other?.contentHeight,
      spacing: other?.spacing,
      borderRadius: other?.borderRadius,
      disableColor: other?.disableColor,
      disableLabelColor: other?.disableLabelColor,
      labelColor: other?.labelColor,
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
        "fontSize": fontSize,
        "buttonSize": buttonWidth,
        "buttonHeight": buttonHeight,
        "contentWidth": contentWidth,
        "contentHeight": contentHeight,
        "spacing": spacing,
        "borderRadius": borderRadius,
        "disableColor": disableColor,
        "disableLabelColor": disableLabelColor,
        "labelColor": labelColor,
      };
}
