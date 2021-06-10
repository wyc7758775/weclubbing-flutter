import 'package:flutter/material.dart';

/// 动作面板主题
class DSActionSheetTheme {
  /// 标题文字大小
  double? titleSize;

  /// 取消文字大小
  double? cancelSize;

  /// 标题文字颜色
  Color? titleColor;

  /// 取消文字颜色
  Color? cancelColor;

  /// 关闭图标大小
  double? iconSize;

  /// 关闭图标颜色
  Color? iconColor;

  /// 最大高
  double? maxHeight;

  /// 标题栏高
  double? titleHeight;

  /// 取消栏高
  double? cancelHeight;

  /// 圆角
  double? borderRadius;

  /// 构造
  DSActionSheetTheme({
    required this.titleColor,
    required this.titleSize,
    required this.cancelColor,
    required this.cancelSize,
    required this.iconSize,
    required this.iconColor,
    required this.maxHeight,
    required this.titleHeight,
    required this.cancelHeight,
    required this.borderRadius,
  });

  /// 复制
  DSActionSheetTheme copyWith({
    double? titleSize,
    double? cancelSize,
    Color? titleColor,
    Color? cancelColor,
    double? iconSize,
    Color? iconColor,
    double? maxHeight,
    double? titleHeight,
    double? cancelHeight,
    double? borderRadius,
  }) {
    return DSActionSheetTheme(
      titleSize: titleSize ?? this.titleSize,
      cancelSize: cancelSize ?? this.cancelSize,
      titleColor: titleColor ?? this.titleColor,
      cancelColor: cancelColor ?? this.cancelColor,
      iconSize: iconSize ?? this.iconSize,
      iconColor: iconColor ?? this.iconColor,
      maxHeight: maxHeight ?? this.maxHeight,
      titleHeight: titleHeight ?? this.titleHeight,
      cancelHeight: cancelHeight ?? this.cancelHeight,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  /// 合并
  DSActionSheetTheme merge(DSActionSheetTheme? other) {
    return copyWith(
      titleSize: other?.titleSize,
      cancelSize: other?.cancelSize,
      titleColor: other?.titleColor,
      cancelColor: other?.cancelColor,
      iconSize: other?.iconSize,
      iconColor: other?.iconColor,
      maxHeight: other?.maxHeight,
      titleHeight: other?.titleHeight,
      cancelHeight: other?.cancelHeight,
      borderRadius: other?.borderRadius,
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
        "titleSize": titleSize,
        "cancelSize": cancelSize,
        "titleColor": titleColor,
        "cancelColor": cancelColor,
        "iconSize": iconSize,
        "iconColor": iconColor,
        "maxHeight": maxHeight,
        "titleHeight": titleHeight,
        "cancelHeight": cancelHeight,
        "borderRadius": borderRadius,
      };
}
