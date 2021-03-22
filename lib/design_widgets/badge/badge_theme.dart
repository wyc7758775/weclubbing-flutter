import 'package:flutter/material.dart';

/// 设计规范-组件规范-徽标规范
class DSBadgeTheme {
  /// 构造
  DSBadgeTheme({
    required this.badgeSize,
    required this.badgeColor,
    required this.badgePadding,
    required this.badgeFontSize,
    required this.badgeBorderWidth,
    required this.badgeBackgroundColor,
    required this.badgeDotColor,
    required this.badgeDotSize,
  });

  /// 徽标大小
  final double badgeSize;

  /// 徽标颜色
  final Color badgeColor;

  /// 徽标内边距
  final double badgePadding;

  /// 徽标字体大小
  final double badgeFontSize;

  /// 徽标边框宽度
  final double badgeBorderWidth;

  /// 徽标背景颜色
  final Color badgeBackgroundColor;

  /// 徽标小红点颜色
  final Color badgeDotColor;

  /// 徽标小红点大小
  final double badgeDotSize;

  /// 复制
  DSBadgeTheme copyWith({
    double? badgeSize,
    Color? badgeColor,
    double? badgePadding,
    double? badgeFontSize,
    double? badgeBorderWidth,
    Color? badgeBackgroundColor,
    Color? badgeDotColor,
    double? badgeDotSize,
  }) {
    return DSBadgeTheme(
      badgeSize: badgeSize ?? this.badgeSize,
      badgeColor: badgeColor ?? this.badgeColor,
      badgePadding: badgePadding ?? this.badgePadding,
      badgeFontSize: badgeFontSize ?? this.badgeFontSize,
      badgeBorderWidth: badgeBorderWidth ?? this.badgeBorderWidth,
      badgeBackgroundColor: badgeBackgroundColor ?? this.badgeBackgroundColor,
      badgeDotColor: badgeDotColor ?? this.badgeDotColor,
      badgeDotSize: badgeDotSize ?? this.badgeDotSize,
    );
  }

  /// 合并
  DSBadgeTheme merge(DSBadgeTheme? other) {
    return copyWith(
      badgeSize: other?.badgeSize,
      badgeColor: other?.badgeColor,
      badgePadding: other?.badgePadding,
      badgeFontSize: other?.badgeFontSize,
      badgeBorderWidth: other?.badgeBorderWidth,
      badgeBackgroundColor: other?.badgeBackgroundColor,
      badgeDotColor: other?.badgeDotColor,
      badgeDotSize: other?.badgeDotSize,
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
        "badgeSize": badgeSize,
        "badgeColor": badgeColor,
        "badgePadding": badgePadding,
        "badgeFontSize": badgeFontSize,
        "badgeBorderWidth": badgeBorderWidth,
        "badgeBackgroundColor": badgeBackgroundColor,
        "badgeDotColor": badgeDotColor,
        "badgeDotSize": badgeDotSize,
      };
}
