import 'package:flutter/material.dart';

/// 消息通知主题
class DSNotifyTheme {
  /// 主要通知颜色
  Color? primaryColor;

  /// 成功通知颜色
  Color? successColor;

  /// 危险通知颜色
  Color? dangerColor;

  /// 警告通知颜色
  Color? warningColor;

  /// 文字颜色
  Color? labelColor;

  /// 文字大小
  double? labelSize;

  /// 构造
  DSNotifyTheme({
    required this.primaryColor,
    required this.successColor,
    required this.dangerColor,
    required this.warningColor,
    required this.labelSize,
    required this.labelColor,
  });

  /// 复制
  DSNotifyTheme copyWith({
    Color? primaryColor,
    Color? successColor,
    Color? dangerColor,
    Color? warningColor,
    Color? labelColor,
    double? labelSize,
  }) {
    return DSNotifyTheme(
      primaryColor: primaryColor ?? this.primaryColor,
      successColor: successColor ?? this.successColor,
      dangerColor: dangerColor ?? this.dangerColor,
      warningColor: warningColor ?? this.warningColor,
      labelColor: labelColor ?? this.labelColor,
      labelSize: labelSize ?? this.labelSize,
    );
  }

  /// 合并
  DSNotifyTheme merge(DSNotifyTheme? other) {
    return copyWith(
      primaryColor: other?.primaryColor,
      successColor: other?.successColor,
      dangerColor: other?.dangerColor,
      warningColor: other?.warningColor,
      labelColor: other?.labelColor,
      labelSize: other?.labelSize,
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
        "primaryColor": primaryColor,
        "successColor": successColor,
        "dangerColor": dangerColor,
        "warningColor": warningColor,
        "labelColor": labelColor,
        "labelSize": labelSize,
      };
}
