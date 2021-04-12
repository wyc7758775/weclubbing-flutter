import 'package:flutter/material.dart';

/// 设计规范-组件规范-滑块规范
class DSShareSheetTheme {
  /// 构造
  DSShareSheetTheme({
    required this.marginLeft,
  });

  /// 进度条高度
  double? marginLeft;

  /// 复制
  DSShareSheetTheme copyWith({
    double? marginLeft,
  }) {
    return DSShareSheetTheme(
      marginLeft: marginLeft ?? this.marginLeft,
    );
  }

  /// 合并
  DSShareSheetTheme merge(DSShareSheetTheme? other) {
    return copyWith(
      marginLeft: other?.marginLeft,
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
        "marginLeft": marginLeft,
      };
}
