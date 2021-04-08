import 'package:flutter/material.dart';

/// 分享面板主题
class DSShareSheetModelTheme {
  /// 横向间距
  double? marginRight;

  /// 图标与文字间距
  double? spacing;

  /// 纵向间距
  double? verticalPadding;

  /// icon大小
  double? iconSize;

  /// 图标颜色
  Color? color;

  /// 构造
  DSShareSheetModelTheme({
    required this.marginRight,
    required this.spacing,
    required this.verticalPadding,
    required this.iconSize,
    required this.color,
  });

  /// 复制
  DSShareSheetModelTheme copyWith({
    double? spacing,
    double? verticalPadding,
    double? iconSize,
    Color? color,
    double? marginRight,
  }) {
    return DSShareSheetModelTheme(
      marginRight: marginRight ?? this.marginRight,
      spacing: spacing ?? this.spacing,
      verticalPadding: verticalPadding ?? this.verticalPadding,
      iconSize: iconSize ?? this.iconSize,
      color: color ?? this.color,
    );
  }

  /// 合并
  DSShareSheetModelTheme merge(DSShareSheetModelTheme? other) {
    return copyWith(
      marginRight: other?.marginRight,
      spacing: other?.spacing,
      verticalPadding: other?.verticalPadding,
      iconSize: other?.iconSize,
      color: other?.color,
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
        "spacing": spacing,
        "verticalPadding": verticalPadding,
        "iconSize": iconSize,
        "color": color,
        "marginRight": marginRight,
      };
}
