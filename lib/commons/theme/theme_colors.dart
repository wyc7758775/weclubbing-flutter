// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';

/// 设计规范-视觉-颜色规范
class ThemeColors {
  /// 主要颜色
  final Color primary; // 主要品牌色

  /// 次要颜色
  final Color secondary; // 次要品牌色

  /// 中性颜色
  final Color gray_1; // 背景色
  final Color gray_2; // 边框、线色
  final Color gray_3; // 文字色，指 disable、提示文字等
  final Color gray_4; // 文字色，指辅助、说明文字
  final Color gray_5; // 文字色，指主文字2
  final Color gray_6; // 文字色，指主文字1
  final Color black; // 黑色
  final Color white; // 白色

  /// 功能颜色
  final Color red; // 警示色，强调色，报错颜色
  final Color green; // 成功色
  final Color blue; // 主要色
  final Color orange; // 辅助色，价格色，玩法tag色

  /// 透明颜色
  Color transparent; // 透明色

  ThemeColors({
    @required this.primary,
    @required this.secondary,
    @required this.black,
    @required this.white,
    @required this.gray_1,
    @required this.gray_2,
    @required this.gray_3,
    @required this.gray_4,
    @required this.gray_5,
    @required this.gray_6,
    @required this.red,
    @required this.green,
    @required this.blue,
    @required this.orange,
  }) {
    transparent = Colors.transparent;
  }

  /// 属性值
  T keyValue<T>(String key) {
    if (key == null) {
      return null;
    }
    final map = toMap();
    if (map.containsKey(key) && map[key] is T) {
      return map[key] as T;
    }
    return null;
  }

  /// 序列化
  Map<String, dynamic> toMap() => <String, dynamic>{
        "black": black,
        "white": white,
        "gray_1": gray_1,
        "gray_2": gray_2,
        "gray_3": gray_3,
        "gray_4": gray_4,
        "gray_5": gray_5,
        "gray_6": gray_6,
        "red": red,
        "green": green,
        "blue": blue,
        "orange": orange,
        "transparent": transparent,
      };
}
