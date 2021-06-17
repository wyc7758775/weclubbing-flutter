import 'package:flutter/material.dart';

/// 设计规范-组件规范-标签栏规范
class DSTabBarTheme {
  /// 构造
  DSTabBarTheme({
    required this.tabBarHeight,
    required this.tabBarIndicatorColor,
    required this.tabBarIndicatorHeight,
    required this.tabBarBackgroundColor,
    required this.tabBarItemFontSize,
    required this.tabBarItemTextColor,
    required this.tabBarItemActiveColor,
    required this.tabBarBubbleItemActiveColor,
    required this.tabBarItemIconSize,
    required this.tabBarItemMarginBottom,
  });

  /// 高度
  final double tabBarHeight;

  /// 底部栏颜色
  final Color tabBarIndicatorColor;

  /// 底部栏高度
  final double tabBarIndicatorHeight;

  /// 背景颜色
  final Color tabBarBackgroundColor;

  /// 字体大小
  final double tabBarItemFontSize;

  /// 字体颜色
  final Color tabBarItemTextColor;

  /// 活动字体大小
  final Color tabBarItemActiveColor;

  /// 气泡活动字体大小
  final Color tabBarBubbleItemActiveColor;

  /// 图标大小
  final double tabBarItemIconSize;

  /// 底部外边距
  final double tabBarItemMarginBottom;

  /// 复制
  DSTabBarTheme copyWith({
    double? tabBarHeight,
    Color? tabBarIndicatorColor,
    double? tabBarIndicatorHeight,
    Color? tabBarBackgroundColor,
    double? tabBarItemFontSize,
    Color? tabBarItemTextColor,
    Color? tabBarItemActiveColor,
    Color? tabBarBubbleItemActiveColor,
    double? tabBarItemIconSize,
    double? tabBarItemMarginBottom,
  }) {
    return DSTabBarTheme(
      tabBarHeight: tabBarHeight ?? this.tabBarHeight,
      tabBarIndicatorColor: tabBarIndicatorColor ?? this.tabBarIndicatorColor,
      tabBarIndicatorHeight:
          tabBarIndicatorHeight ?? this.tabBarIndicatorHeight,
      tabBarBackgroundColor:
          tabBarBackgroundColor ?? this.tabBarBackgroundColor,
      tabBarItemFontSize: tabBarItemFontSize ?? this.tabBarItemFontSize,
      tabBarItemTextColor: tabBarItemTextColor ?? this.tabBarItemTextColor,
      tabBarItemActiveColor:
          tabBarItemActiveColor ?? this.tabBarItemActiveColor,
      tabBarBubbleItemActiveColor:
          tabBarBubbleItemActiveColor ?? this.tabBarBubbleItemActiveColor,
      tabBarItemIconSize: tabBarItemIconSize ?? this.tabBarItemIconSize,
      tabBarItemMarginBottom:
          tabBarItemMarginBottom ?? this.tabBarItemMarginBottom,
    );
  }

  /// 合并
  DSTabBarTheme merge(DSTabBarTheme? other) {
    return copyWith(
      tabBarHeight: other?.tabBarHeight,
      tabBarIndicatorColor: other?.tabBarIndicatorColor,
      tabBarIndicatorHeight: other?.tabBarIndicatorHeight,
      tabBarBackgroundColor: other?.tabBarBackgroundColor,
      tabBarItemFontSize: other?.tabBarItemFontSize,
      tabBarItemTextColor: other?.tabBarItemTextColor,
      tabBarItemActiveColor: other?.tabBarItemActiveColor,
      tabBarBubbleItemActiveColor: other?.tabBarBubbleItemActiveColor,
      tabBarItemIconSize: other?.tabBarItemIconSize,
      tabBarItemMarginBottom: other?.tabBarItemMarginBottom,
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
        "tabBarHeight": tabBarHeight,
        "tabBarIndicatorColor": tabBarIndicatorColor,
        "tabBarIndicatorHeight": tabBarIndicatorHeight,
        "tabBarBackgroundColor": tabBarBackgroundColor,
        "tabBarItemFontSize": tabBarItemFontSize,
        "tabBarItemTextColor": tabBarItemTextColor,
        "tabBarItemActiveColor": tabBarItemActiveColor,
        "tabBarBubbleItemActiveColor": tabBarBubbleItemActiveColor,
        "tabBarItemIconSize": tabBarItemIconSize,
        "tabBarItemMarginBottom": tabBarItemMarginBottom,
      };
}
