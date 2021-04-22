import 'package:flutter/material.dart';

/// 设计规范-组件规范-倒计时规范
class DSCountDownTheme {
  /// 构造
  DSCountDownTheme({
    required this.countDownTextColor,
    required this.countDownFontSize,
    // required this.countDownLineHeight,
  });

  /// 文字颜色
  final Color countDownTextColor;

  /// 文字大小
  final double countDownFontSize;

  /// 文字行高
  // final double countDownLineHeight;

  /// 复制
  DSCountDownTheme copyWith({
    Color? countDownTextColor,
    double? countDownFontSize,
    // double? countDownLineHeight,
  }) {
    return DSCountDownTheme(
      countDownTextColor: countDownTextColor ?? this.countDownTextColor,
      countDownFontSize: countDownFontSize ?? this.countDownFontSize,
      // countDownLineHeight: countDownLineHeight ?? this.countDownLineHeight,
    );
  }

  /// 合并
  DSCountDownTheme merge(DSCountDownTheme? other) {
    return copyWith(
      countDownTextColor: other?.countDownTextColor,
      countDownFontSize: other?.countDownFontSize,
      // countDownLineHeight: other?.countDownLineHeight,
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
        "countDownTextColor": countDownTextColor,
        "countDownFontSize": countDownFontSize,
        // "countDownLineHeight": countDownLineHeight,
      };
}
