import 'package:flutter/material.dart';

/// 分类选择主题
class DSSidebarTheme {
  /// 字体大小
  double? labelSize;

  /// 字体颜色
  Color? labelColor;

  /// 激活背景颜色
  Color? activeBackgroundColor;

  /// 背景颜色
  Color? backgroundColor;

  /// 选中颜色
  Color? activeColor;

  /// 禁用颜色
  Color? disableColor;

  /// 指示器宽
  double? indicatorWidth;

  /// 指示器高
  double? indicatorHeight;

  /// 选项高
  double? itemHeight;

  /// 构造
  DSSidebarTheme({
    required this.labelColor,
    required this.labelSize,
    required this.activeBackgroundColor,
    required this.backgroundColor,
    required this.activeColor,
    required this.disableColor,
    required this.indicatorHeight,
    required this.indicatorWidth,
    required this.itemHeight,
  });

  /// 复制
  DSSidebarTheme copyWith({
    double? labelSize,
    Color? labelColor,
    Color? activeBackgroundColor,
    Color? backgroundColor,
    Color? activeColor,
    Color? disableColor,
    double? indicatorWidth,
    double? indicatorHeight,
    double? itemHeight,
  }) {
    return DSSidebarTheme(
      labelSize: labelSize ?? this.labelSize,
      labelColor: labelColor ?? this.labelColor,
      activeBackgroundColor: activeBackgroundColor ?? this.activeBackgroundColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      activeColor: activeColor ?? this.activeColor,
      disableColor: disableColor ?? this.disableColor,
      indicatorHeight: indicatorHeight ?? this.indicatorHeight,
      indicatorWidth: indicatorWidth ?? this.indicatorWidth,
      itemHeight : itemHeight ?? this.itemHeight,
    );
  }

  /// 合并
  DSSidebarTheme merge(DSSidebarTheme? other) {
    return copyWith(
      labelSize: other?.labelSize,
      labelColor: other?.labelColor,
      activeBackgroundColor: other?.activeBackgroundColor,
      backgroundColor: other?.backgroundColor,
      activeColor: other?.activeColor,
      disableColor: other?.disableColor,
      indicatorHeight: other?.indicatorHeight,
      indicatorWidth: other?.indicatorWidth,
      itemHeight: other?.itemHeight,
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
    "labelSize": labelSize,
    "labelColor": labelColor,
    "activeBackgroundColor": activeBackgroundColor,
    "backgroundColor": backgroundColor,
    "activeColor": activeColor,
    "disableColor": disableColor,
    "indicatorHeight": indicatorHeight,
    "indicatorWidth": indicatorWidth,
    "itemHeight": itemHeight,
  };
}
