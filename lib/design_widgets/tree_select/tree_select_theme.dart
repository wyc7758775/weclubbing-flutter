import 'package:flutter/material.dart';

/// 分类选择主题
class DSTreeSelectTheme {
  /// 左选项字体大小
  double? leftLabelSize;

  /// 左选项字体颜色
  Color? leftLabelColor;

  /// 右选项字体大小
  double? rightLabelSize;

  /// 右选项字体颜色
  Color? rightLabelColor;

  /// 左选项激活颜色
  Color? activeBackgroundColor;

  /// 左选项背景颜色
  Color? backgroundColor;

  /// 选中颜色
  Color? activeColor;

  /// 禁用颜色
  Color? disableColor;

  /// 图标大小
  double? iconSize;

  /// 指示器宽
  double? indicatorWidth;

  /// 指示器高
  double? indicatorHeight;

  /// 左选项高
  double? leftItemHeight;

  /// 右选项高
  double? rightItemHeight;

  /// 右选项水平padding
  double? paddingHorizontal;

  /// 构造
  DSTreeSelectTheme({
    required this.leftLabelColor,
    required this.leftLabelSize,
    required this.rightLabelColor,
    required this.rightLabelSize,
    required this.activeColor,
    required this.activeBackgroundColor,
    required this.backgroundColor,
    required this.disableColor,
    required this.iconSize,
    required this.indicatorHeight,
    required this.indicatorWidth,
    required this.leftItemHeight,
    required this.rightItemHeight,
    required this.paddingHorizontal,
  });

  /// 复制
  DSTreeSelectTheme copyWith({
    double? leftLabelSize,
    Color? leftLabelColor,
    double? rightLabelSize,
    Color? rightLabelColor,
    Color? activeBackgroundColor,
    Color? backgroundColor,
    Color? activeColor,
    Color? disableColor,
    double? iconSize,
    double? indicatorHeight,
    double? indicatorWidth,
    double? leftItemHeight,
    double? rightItemHeight,
    double? paddingHorizontal,
  }) {
    return DSTreeSelectTheme(
      leftLabelSize: leftLabelSize ?? this.leftLabelSize,
      leftLabelColor: leftLabelColor ?? this.leftLabelColor,
      rightLabelSize: rightLabelSize ?? this.rightLabelSize,
      rightLabelColor: rightLabelColor ?? this.rightLabelColor,
      activeBackgroundColor:
          activeBackgroundColor ?? this.activeBackgroundColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      activeColor: activeColor ?? this.activeColor,
      disableColor: disableColor ?? this.disableColor,
      iconSize: iconSize ?? this.iconSize,
      indicatorHeight: indicatorHeight ?? this.indicatorHeight,
      indicatorWidth: indicatorWidth ?? this.indicatorWidth,
      leftItemHeight: leftItemHeight ?? this.leftItemHeight,
      rightItemHeight: rightItemHeight ?? this.rightItemHeight,
        paddingHorizontal : paddingHorizontal ?? this.paddingHorizontal,
    );
  }

  /// 合并
  DSTreeSelectTheme merge(DSTreeSelectTheme? other) {
    return copyWith(
      leftLabelSize: other?.leftLabelSize,
      leftLabelColor: other?.leftLabelColor,
      rightLabelSize: other?.rightLabelSize,
      rightLabelColor: other?.rightLabelColor,
      activeBackgroundColor: other?.activeBackgroundColor,
      backgroundColor: other?.backgroundColor,
      activeColor: other?.activeColor,
      disableColor: other?.disableColor,
      iconSize: other?.iconSize,
      indicatorHeight: other?.indicatorHeight,
      indicatorWidth: other?.indicatorWidth,
      leftItemHeight: other?.leftItemHeight,
      rightItemHeight: other?.rightItemHeight,
        paddingHorizontal: other?.paddingHorizontal,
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
        "leftLabelSize": leftLabelSize,
        "leftLabelColor": leftLabelColor,
        "rightLabelSize": rightLabelSize,
        "rightLabelColor": rightLabelColor,
        "activeBackgroundColor": activeBackgroundColor,
        "backgroundColor": backgroundColor,
        "activeColor": activeColor,
        "disableColor": disableColor,
        "iconSize": iconSize,
        "indicatorHeight": indicatorHeight,
        "indicatorWidth": indicatorWidth,
        "leftItemHeight": leftItemHeight,
        "rightItemHeight": rightItemHeight,
        "paddingHorizontal": paddingHorizontal,
      };
}
