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

  /// 构造
  DSFieldTheme({
    this.labelColor,
    this.labelSize,
    this.placeholderColor,
    this.placeholderSize,
    this.textColor,
    this.textSize,
    this.labelWidth,
    this.leftIconSize,
    this.rightIconSize,
    this.borderBottomWidth,
    this.borderBottomColor,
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
      };
}
