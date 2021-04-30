import 'package:flutter/material.dart';

/// 输入框主题
class DSFieldTheme {
  /// 左侧文本颜色
  Color? labelColor;

  /// 左侧文本大小
  double? labelSize;

  /// 提示文字大小
  double? placeholderSize;

  /// 提示文字颜色
  Color? placeholderColor;

  /// 输入文字颜色
  Color? textColor;

  /// 输入文字大小
  double? textSize;

  /// 左侧文本宽
  double? labelWidth;

  /// 左侧图标大小
  double? leftIconSize;

  /// 右侧图标大小
  double? rightIconSize;

  /// 下边框粗细
  double? borderBottomWidth;

  /// 下边框颜色
  Color? borderBottomColor;

  /// 错误文字大小
  double? errorSize;

  /// 错误文字颜色
  Color? errorColor;

  /// 背景颜色
  Color? backgroundColor;

  /// 高度
  double? minHeight;

  /// 水平内边距
  double? paddingHorizontal;

  /// 底边宽
  double? borderWidth;

  /// 底边颜色
  Color? borderColor;

  /// 禁用颜色
  Color? disableColor;

  /// 构造
  DSFieldTheme({
    required this.labelColor,
    required this.labelSize,
    required this.placeholderColor,
    required this.placeholderSize,
    required this.textColor,
    required this.textSize,
    required this.labelWidth,
    required this.leftIconSize,
    required this.rightIconSize,
    required this.borderBottomWidth,
    required this.borderBottomColor,
    required this.errorColor,
    required this.errorSize,
    required this.backgroundColor,
    required this.minHeight,
    required this.paddingHorizontal,
    required this.borderWidth,
    required this.borderColor,
    required this.disableColor,
  });

  /// 复制
  DSFieldTheme copyWith({
    Color? labelColor,
    double? labelSize,
    double? placeholderSize,
    Color? placeholderColor,
    Color? textColor,
    double? textSize,
    double? labelWidth,
    double? leftIconSize,
    double? rightIconSize,
    double? borderBottomWidth,
    Color? borderBottomColor,
    double? errorSize,
    Color? errorColor,
    Color? backgroundColor,
    double? minHeight,
    double? paddingHorizontal,
    double? borderWidth,
    Color? borderColor,
    Color? disableColor,
  }) {
    return DSFieldTheme(
      labelColor: labelColor ?? this.labelColor,
      labelSize: labelSize ?? this.labelSize,
      placeholderSize: placeholderSize ?? this.placeholderSize,
      placeholderColor: placeholderColor ?? this.placeholderColor,
      textColor: textColor ?? this.textColor,
      textSize: textSize ?? this.textSize,
      labelWidth: labelWidth ?? this.labelWidth,
      leftIconSize: leftIconSize ?? this.leftIconSize,
      rightIconSize: rightIconSize ?? this.rightIconSize,
      borderBottomWidth: borderBottomWidth ?? this.borderBottomWidth,
      borderBottomColor: borderBottomColor ?? this.borderBottomColor,
      errorSize: errorSize ?? this.errorSize,
      errorColor: errorColor ?? this.errorColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      minHeight: minHeight ?? this.minHeight,
      paddingHorizontal: paddingHorizontal ?? this.paddingHorizontal,
      borderWidth: borderWidth ?? this.borderWidth,
      borderColor: borderColor ?? this.borderColor,
      disableColor: disableColor ?? this.disableColor,
    );
  }

  /// 合并
  DSFieldTheme merge(DSFieldTheme? other) {
    return copyWith(
      labelColor: other?.labelColor,
      labelSize: other?.labelSize,
      placeholderSize: other?.placeholderSize,
      placeholderColor: other?.placeholderColor,
      textColor: other?.textColor,
      textSize: other?.textSize,
      labelWidth: other?.labelWidth,
      leftIconSize: other?.leftIconSize,
      rightIconSize: other?.rightIconSize,
      borderBottomWidth: other?.borderBottomWidth,
      borderBottomColor: other?.borderBottomColor,
      errorSize: other?.errorSize,
      errorColor: other?.errorColor,
      backgroundColor: other?.backgroundColor,
      minHeight: other?.minHeight,
      paddingHorizontal: other?.paddingHorizontal,
      borderWidth: other?.borderWidth,
      borderColor: other?.borderColor,
      disableColor: other?.disableColor,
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
        "labelColor": labelColor,
        "labelSize": labelSize,
        "placeholderSize": placeholderSize,
        "placeholderColor": placeholderColor,
        "textColor": textColor,
        "textSize": textSize,
        "labelWidth": labelWidth,
        "leftIconSize": leftIconSize,
        "rightIconSize": rightIconSize,
        "borderBottomWidth": borderBottomWidth,
        "borderBottomColor": borderBottomColor,
        "errorSize": errorSize,
        "errorColor": errorColor,
        "backgroundColor": backgroundColor,
        "minHeight": minHeight,
        "paddingHorizontal": paddingHorizontal,
        "borderWidth": borderWidth,
        "borderColor": borderColor,
        "disableColor": disableColor,
      };
}
