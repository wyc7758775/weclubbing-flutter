import 'package:flutter/material.dart';

/// 设计规范-组件规范-开关规范
class DSSwitchTheme {
  /// 构造
  DSSwitchTheme({
    required this.switchSize,
    required this.switchWidth,
    required this.switchHeight,
    required this.switchPadding,
    required this.switchActiveColor,
    required this.switchInactiveColor,
    required this.switchCircleColor,
    required this.switchTransitionDuration,
    required this.switchDisabledOpacity,
  });

  /// 大小
  final double switchSize;

  /// 宽度
  final double switchWidth;

  /// 高度
  final double switchHeight;

  /// 内边距
  final double switchPadding;

  /// 开背景颜色
  final Color switchActiveColor;

  /// 关背景颜色
  final Color switchInactiveColor;

  /// 圆圈背景颜色
  final Color switchCircleColor;

  /// 动画时间
  final Duration switchTransitionDuration;

  /// 禁用透明度
  final double switchDisabledOpacity;

  /// 复制
  DSSwitchTheme copyWith({
    double? switchSize,
    double? switchWidth,
    double? switchHeight,
    double? switchPadding,
    Color? switchActiveColor,
    Color? switchInactiveColor,
    Color? switchCircleColor,
    Duration? switchTransitionDuration,
    double? switchDisabledOpacity,
  }) {
    return DSSwitchTheme(
      switchSize: switchSize ?? this.switchSize,
      switchWidth: switchWidth ?? this.switchWidth,
      switchHeight: switchHeight ?? this.switchHeight,
      switchPadding: switchPadding ?? this.switchPadding,
      switchActiveColor: switchActiveColor ?? this.switchActiveColor,
      switchInactiveColor: switchInactiveColor ?? this.switchInactiveColor,
      switchCircleColor: switchCircleColor ?? this.switchCircleColor,
      switchTransitionDuration:
          switchTransitionDuration ?? this.switchTransitionDuration,
      switchDisabledOpacity:
          switchDisabledOpacity ?? this.switchDisabledOpacity,
    );
  }

  /// 合并
  DSSwitchTheme merge(DSSwitchTheme? other) {
    return copyWith(
      switchSize: other?.switchSize,
      switchWidth: other?.switchWidth,
      switchHeight: other?.switchHeight,
      switchPadding: other?.switchPadding,
      switchActiveColor: other?.switchActiveColor,
      switchInactiveColor: other?.switchInactiveColor,
      switchCircleColor: other?.switchCircleColor,
      switchTransitionDuration: other?.switchTransitionDuration,
      switchDisabledOpacity: other?.switchDisabledOpacity,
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
        "switchSize": switchSize,
        "switchWidth": switchWidth,
        "switchHeight": switchHeight,
        "switchPadding": switchPadding,
        "switchActiveColor": switchActiveColor,
        "switchInactiveColor": switchInactiveColor,
        "switchCircleColor": switchCircleColor,
        "switchTransitionDuration": switchTransitionDuration,
        "switchDisabledOpacity": switchDisabledOpacity,
      };
}
