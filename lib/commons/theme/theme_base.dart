// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';

/// 设计规范-视觉-基础规范
class ThemeBase {
  /// 渐变
  // Gradient gradient;

  /// 组件颜色
  final Color textColor;
  final Color activeColor;
  final double activeOpacity;
  final double disabledOpacity;
  final Color backgroundColor;
  final Color textLinkColor;

  /// 间隔
  final double spaceXs2;
  final double spaceXs1;
  final double spaceXs;
  final double spaceSm;
  final double spaceMd;
  final double spaceLg;

  /// 字体家族
  final String fontFamily;

  /// 字体大小
  final double fontSizeXs2;
  final double fontSizeXs1;
  final double fontSizeXs;
  final double fontSizeSm;
  final double fontSizeMd;
  final double fontSizeLg;

  /// 字体厚度
  final FontWeight fontWeightLight;
  final FontWeight fontWeightNormal;
  final FontWeight fontWeightBold;

  /// 字体行高
  // final double lineHeightXs2;
  // final double lineHeightXs1;
  // final double lineHeightXs;
  // final double lineHeightSm;
  // final double lineHeightMd;
  // final double lineHeightLg;

  /// 边框
  final Color borderColor;
  final double borderWidthBase;
  final double borderWidthHairline;
  final double borderRadiusSm;
  final double borderRadiusMd;
  final double borderRadiusLg;
  final double borderRadiusMax;

  /// 阴影
  final Shadow shadow;

  /// 初始化
  ThemeBase({
    // required this.gradient,
    required this.textColor,
    required this.activeColor,
    required this.activeOpacity,
    required this.disabledOpacity,
    required this.backgroundColor,
    required this.textLinkColor,
    required this.spaceXs2,
    required this.spaceXs1,
    required this.spaceXs,
    required this.spaceSm,
    required this.spaceMd,
    required this.spaceLg,
    required this.fontFamily,
    required this.fontSizeXs2,
    required this.fontSizeXs1,
    required this.fontSizeXs,
    required this.fontSizeSm,
    required this.fontSizeMd,
    required this.fontSizeLg,
    required this.fontWeightLight,
    required this.fontWeightNormal,
    required this.fontWeightBold,
    // required this.lineHeightXs2,
    // required this.lineHeightXs1,
    // required this.lineHeightXs,
    // required this.lineHeightSm,
    // required this.lineHeightMd,
    // required this.lineHeightLg,
    required this.borderColor,
    required this.borderWidthBase,
    required this.borderWidthHairline,
    required this.borderRadiusSm,
    required this.borderRadiusMd,
    required this.borderRadiusLg,
    required this.borderRadiusMax,
    required this.shadow,
  });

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
        // "gradient":gradient,
        "textColor": textColor,
        "activeColor": activeColor,
        "activeOpacity": activeOpacity,
        "disabledOpacity": disabledOpacity,
        "backgroundColor": backgroundColor,
        "textLinkColor": textLinkColor,
        "spaceXs2": spaceXs2,
        "spaceXs1": spaceXs1,
        "spaceXs": spaceXs,
        "spaceSm": spaceSm,
        "spaceMd": spaceMd,
        "spaceLg": spaceLg,
        "fontFamily": fontFamily,
        "fontSizeXs2": fontSizeXs2,
        "fontSizeXs1": fontSizeXs1,
        "fontSizeXs": fontSizeXs,
        "fontSizeSm": fontSizeSm,
        "fontSizeMd": fontSizeMd,
        "fontSizeLg": fontSizeLg,
        "fontWeightLight": fontWeightLight,
        "fontWeightNormal": fontWeightNormal,
        "fontWeightBold": fontWeightBold,
        // "lineHeightXs2": lineHeightXs2,
        // "lineHeightXs1": lineHeightXs1,
        // "lineHeightXs": lineHeightXs,
        // "lineHeightSm": lineHeightSm,
        // "lineHeightMd": lineHeightMd,
        // "lineHeightLg": lineHeightLg,
        "borderColor": borderColor,
        "borderWidthBase": borderWidthBase,
        "borderWidthHairline": borderWidthHairline,
        "borderRadiusSm": borderRadiusSm,
        "borderRadiusMd": borderRadiusMd,
        "borderRadiusLg": borderRadiusLg,
        "borderRadiusMax": borderRadiusMax,
        "shadow": shadow,
      };
}
