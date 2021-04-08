import 'package:flutter/material.dart';

/// 动作面板选项主题
class DSActionSheetModelTheme {
  /// 标题大小
  double? titleSize;

  /// 描述大小
  double? descriptionSize;

  /// 标题颜色
  Color? titleColor;

  /// 描述颜色
  Color? descriptionColor;

  /// 标题与描述间距
  double? spacing;

  /// 构造
  DSActionSheetModelTheme({
    required this.titleSize,
    required this.descriptionColor,
    required this.descriptionSize,
    required this.titleColor,
    required this.spacing,
  });

  /// 复制
  DSActionSheetModelTheme copyWith({
    double? titleSize,
    double? descriptionSize,
    Color? titleColor,
    Color? descriptionColor,
    double? spacing,
  }) {
    return DSActionSheetModelTheme(
      titleSize: titleSize ?? this.titleSize,
      descriptionSize: descriptionSize ?? this.descriptionSize,
      titleColor: titleColor ?? this.titleColor,
      descriptionColor: descriptionColor ?? this.descriptionColor,
      spacing: spacing ?? this.spacing,
    );
  }

  /// 合并
  DSActionSheetModelTheme merge(DSActionSheetModelTheme? other) {
    return copyWith(
      titleSize: other?.titleSize,
      descriptionSize: other?.descriptionSize,
      titleColor: other?.titleColor,
      descriptionColor: other?.descriptionColor,
      spacing: other?.spacing,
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
        "descriptionSize": descriptionSize,
        "titleColor": titleColor,
        "descriptionColor": descriptionColor,
        "spacing": spacing,
      };
}
