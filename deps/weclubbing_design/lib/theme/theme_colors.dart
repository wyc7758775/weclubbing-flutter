import 'package:flutter/material.dart';

/// 设计规范-视觉-颜色规范
class ThemeColors {
  /// 构造
  ThemeColors({
    required this.primary,
    required this.secondary,
    required this.gray,
    required this.gray_1,
    required this.gray_2,
    required this.gray_3,
    required this.gray_4,
    required this.black2,
    required this.black,
    required this.white,
    required this.red,
    required this.orange,
  });

  /// 掌创人生默认色
  final Color primary;

  /// 掌创人生默认辅助色
  final Color secondary;

  /// 背景色
  final Color gray_4;

  /// 边框、线色
  final Color gray_3;

  /// 文字色，指 disable、提示文字等
  final Color gray_2;

  /// 文字色，指辅助、说明文字
  final Color gray_1;

  /// 文字色，指主文字2
  final Color gray;

  /// 文字色，指主文字1
  final Color black2;

  /// 黑色
  final Color black;

  /// 白色
  final Color white;

  /// 警示色，强调色，报错颜色
  final Color red;

  /// 辅助色，价格色，玩法tag色，品牌色
  final Color orange;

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
        "primary": primary,
        "secondary": secondary,
        "gray_4": gray_4,
        "gray_3": gray_3,
        "gray_2": gray_2,
        "gray_1": gray_1,
        "gray": gray,
        "black2": black2,
        "black": black,
        "white": white,
        "red": red,
        "orange": orange,
      };
}
