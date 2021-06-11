// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';

/// 设计规范-视觉-基础规范
class ThemeBase {
  /// 构造
  ThemeBase({
    required this.fontFamily,
    required this.fontSize10,
    required this.fontSize11,
    required this.fontSize12,
    required this.fontSize13,
    required this.fontSize14,
    required this.fontSize15,
    required this.fontSize18,
    required this.fontWeightMedium,
    required this.fontWeightBold,
    required this.lineHeight15,
    required this.lineHeight17,
    required this.lineHeight20,
    required this.lineHeight22,
    required this.lineHeight24,
    required this.largeRadius,
    required this.mediumRadius,
    required this.smallRadius,
    required this.shadow,
    required this.space2,
    required this.space4,
    required this.space8,
    required this.space12,
    required this.space16,
    required this.space24,
    required this.borderWidthBase,
    required this.borderWidthHairline,
  });

  /// 字体家族
  final String fontFamily;

  /// 字体大小
  final double fontSize10;
  final double fontSize11;
  final double fontSize12;
  final double fontSize13;
  final double fontSize14;
  final double fontSize15;
  final double fontSize18;

  /// 字体厚度
  final FontWeight fontWeightMedium;
  final FontWeight fontWeightBold;

  /// 字体行高
  final double lineHeight15;
  final double lineHeight17;
  final double lineHeight20;
  final double lineHeight22;
  final double lineHeight24;

  /// 圆角
  final double largeRadius;
  final double mediumRadius;
  final double smallRadius;

  /// 阴影
  final Shadow shadow;

  /// 间隔
  final double space2;
  final double space4;
  final double space8;
  final double space12;
  final double space16;
  final double space24;

  /// 边框
  final double borderWidthBase;
  final double borderWidthHairline;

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
        "fontFamily": fontFamily,
        "fontSize10": fontSize10,
        "fontSize11": fontSize11,
        "fontSize12": fontSize12,
        "fontSize13": fontSize13,
        "fontSize14": fontSize14,
        "fontSize15": fontSize15,
        "fontSize18": fontSize18,
        "fontWeightMedium": fontWeightMedium,
        "fontWeightBold": fontWeightBold,
        "lineHeight15": lineHeight15,
        "lineHeight17": lineHeight17,
        "lineHeight20": lineHeight20,
        "lineHeight22": lineHeight22,
        "lineHeight24": lineHeight24,
        "largeRadius": largeRadius,
        "mediumRadius": mediumRadius,
        "smallRadius": smallRadius,
        "shadow": shadow,
        "space2": space2,
        "space4": space4,
        "space8": space8,
        "space12": space12,
        "space16": space16,
        "space24": space24,
        "borderWidthBase": borderWidthBase,
        "borderWidthHairline": borderWidthHairline,
      };
}
