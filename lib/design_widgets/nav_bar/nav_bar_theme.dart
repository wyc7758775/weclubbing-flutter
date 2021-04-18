import 'package:flutter/material.dart';

/// 设计规范-组件规范-导航栏规范
class DSNavBarTheme {
  /// 构造
  DSNavBarTheme({
    required this.navBarHeight,
    required this.navBarBackgroundColor,
    required this.navBarArrowSize,
    required this.navBarIconColor,
    required this.navBarTextColor,
    required this.navBarTitleFontSize,
    required this.navBarTitleTextColor,
    required this.navBarLeftWidth,
    required this.navBarRightWidth,
  });

  /// 高
  final double navBarHeight;

  /// 背景颜色
  final Color navBarBackgroundColor;

  /// 箭头图标大小
  final double navBarArrowSize;

  /// 图标颜色
  final Color navBarIconColor;

  /// 字体颜色
  final Color navBarTextColor;

  /// 标题字体大小
  final double navBarTitleFontSize;

  /// 标题字体颜色
  final Color navBarTitleTextColor;

  /// 左侧宽度
  final double navBarLeftWidth;

  /// 右侧宽度
  final double navBarRightWidth;

  /// 复制
  DSNavBarTheme copyWith({
    double? navBarHeight,
    Color? navBarBackgroundColor,
    double? navBarArrowSize,
    Color? navBarIconColor,
    Color? navBarTextColor,
    double? navBarTitleFontSize,
    Color? navBarTitleTextColor,
    double? navBarLeftWidth,
    double? navBarRightWidth,
  }) {
    return DSNavBarTheme(
      navBarHeight: navBarHeight ?? this.navBarHeight,
      navBarBackgroundColor:
          navBarBackgroundColor ?? this.navBarBackgroundColor,
      navBarArrowSize: navBarArrowSize ?? this.navBarArrowSize,
      navBarIconColor: navBarIconColor ?? this.navBarIconColor,
      navBarTextColor: navBarTextColor ?? this.navBarTextColor,
      navBarTitleFontSize: navBarTitleFontSize ?? this.navBarTitleFontSize,
      navBarTitleTextColor: navBarTitleTextColor ?? this.navBarTitleTextColor,
      navBarLeftWidth: navBarLeftWidth ?? this.navBarLeftWidth,
      navBarRightWidth: navBarRightWidth ?? this.navBarRightWidth,
    );
  }

  /// 合并
  DSNavBarTheme merge(DSNavBarTheme? other) {
    return copyWith(
      navBarHeight: other?.navBarHeight,
      navBarBackgroundColor: other?.navBarBackgroundColor,
      navBarArrowSize: other?.navBarArrowSize,
      navBarIconColor: other?.navBarIconColor,
      navBarTextColor: other?.navBarTextColor,
      navBarTitleFontSize: other?.navBarTitleFontSize,
      navBarTitleTextColor: other?.navBarTitleTextColor,
      navBarLeftWidth: other?.navBarLeftWidth,
      navBarRightWidth: other?.navBarRightWidth,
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
        "navBarHeight": navBarHeight,
        "navBarBackgroundColor": navBarBackgroundColor,
        "navBarArrowSize": navBarArrowSize,
        "navBarIconColor": navBarIconColor,
        "navBarTextColor": navBarTextColor,
        "navBarTitleFontSize": navBarTitleFontSize,
        "navBarTitleTextColor": navBarTitleTextColor,
        "navBarLeftWidth": navBarLeftWidth,
        "navBarRightWidth": navBarRightWidth,
      };
}
