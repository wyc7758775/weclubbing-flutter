import 'package:flutter/material.dart';

/// 设计规范-组件规范-滑块规范
class DSStepsTheme {
  /// 构造
  DSStepsTheme({
    required this.finishLineColor,
    required this.unFinishLineColor,
    required this.lineWidth,
    required this.finishPointColor,
    required this.unFinishPointColor,
    required this.activePointColor,
    required this.pointSize,
    required this.activePointSize,
    required this.spacing,
  });

  /// 已完成线颜色
  Color? finishLineColor;

  /// 未完成线颜色
  Color? unFinishLineColor;

  /// 线宽
  double? lineWidth;

  /// 已完成点颜色
  Color? finishPointColor;

  /// 未完成点颜色
  Color? unFinishPointColor;

  /// 激活点颜色
  Color? activePointColor;

  /// 点大小
  double? pointSize;

  /// 激活点大小
  double? activePointSize;

  /// 点离组件间距
  double? spacing;

  /// 复制
  DSStepsTheme copyWith({
    Color? finishLineColor,
    Color? unFinishLineColor,
    double? lineWidth,
    Color? finishPointColor,
    Color? unFinishPointColor,
    Color? activePointColor,
    double? pointSize,
    double? activePointSize,
    double? spacing,
  }) {
    return DSStepsTheme(
        finishLineColor: finishLineColor ?? this.finishLineColor,
        unFinishLineColor: unFinishLineColor ?? this.unFinishLineColor,
        lineWidth: lineWidth ?? this.lineWidth,
        finishPointColor: finishPointColor ?? this.finishPointColor,
        unFinishPointColor: unFinishPointColor ?? this.unFinishPointColor,
        activePointColor: activePointColor ?? this.activePointColor,
        pointSize: pointSize ?? this.pointSize,
        activePointSize: activePointSize ?? this.activePointSize,
        spacing: spacing ?? this.spacing);
  }

  /// 合并
  DSStepsTheme merge(DSStepsTheme? other) {
    return copyWith(
        finishLineColor: other?.finishLineColor,
        unFinishLineColor: other?.unFinishLineColor,
        lineWidth: other?.lineWidth,
        finishPointColor: other?.finishPointColor,
        unFinishPointColor: other?.unFinishPointColor,
        activePointColor: other?.activePointColor,
        pointSize: other?.pointSize,
        activePointSize: other?.activePointSize,
        spacing: other?.spacing);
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
        "finishLineColor": finishLineColor,
        "unFinishLineColor": unFinishLineColor,
        "lineWidth": lineWidth,
        "finishPointColor": finishPointColor,
        "unFinishPointColor": unFinishPointColor,
        "activePointColor": activePointColor,
        "pointWidth": pointSize,
        "activePointWidth": activePointSize,
        "spacing": spacing
      };
}
