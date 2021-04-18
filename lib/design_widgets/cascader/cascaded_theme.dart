import 'package:flutter/material.dart';
import 'package:weclubbing/routes/design_widget_example/pages/icon_example.dart';

/// 动作面板主题
class DSCascadedTheme {
  /// tab栏背景颜色
  Color? tabBackgroundColor;

  /// 激活颜色
  Color? activeColor;

  /// tab文字大小
  double? titleSize;

  /// 选项文字大小
  double? labelSize;

  /// icon大小
  double? iconSize;

  /// 构造
  DSCascadedTheme({
    required this.tabBackgroundColor,
    required this.activeColor,
    required this.titleSize,
    required this.labelSize,
    required this.iconSize,
  });

  /// 复制
  DSCascadedTheme copyWith({
    Color? tabBackgroundColor,
    Color? activeColor,
    double? titleSize,
    double? labelSize,
    double? iconSize,
  }) {
    return DSCascadedTheme(
      tabBackgroundColor: tabBackgroundColor ?? this.tabBackgroundColor,
      activeColor: activeColor ?? this.activeColor,
      titleSize: titleSize ?? this.titleSize,
      labelSize: labelSize ?? this.labelSize,
      iconSize: iconSize ?? this.iconSize,
    );
  }

  /// 合并
  DSCascadedTheme merge(DSCascadedTheme? other) {
    return copyWith(
      tabBackgroundColor: other?.tabBackgroundColor,
      activeColor: other?.activeColor,
      titleSize: other?.titleSize,
      labelSize: other?.labelSize,
      iconSize: other?.iconSize,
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
        "tabBackgroundColor": tabBackgroundColor,
        "activeColor": activeColor,
        "titleSize": titleSize,
        "labelSize": labelSize,
        "iconSize": iconSize,
      };
}
