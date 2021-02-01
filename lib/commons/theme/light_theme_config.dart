// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';

import 'package:weclubbing/commons/theme/base_theme_config.dart';

/// 设计规范
class LightThemeConfig implements BaseThemeConfig {
  /// 颜色
  @override
  Color colorBrand = const Color(0xFF007AFF);
  @override
  Color colorSuccess = const Color(0xFF35C659); // 通过色
  @override
  Color colorError = const Color(0xFFFF3B30); // 错误色
  @override
  Color colorWarn = const Color(0xFFFF9500); // 警告色
  @override
  Color colorLink = const Color(0xFF5AC8FA); // 链接色
  @override
  Color colorBackground = const Color(0xFFFFFFFF); // 背景色
  @override
  Color colorN1 = const Color(0xFFFFFFFF); // 常用色
  @override
  Color colorN2 = const Color(0xFFF2F2F7); //
  @override
  Color colorN3 = const Color(0xFFE5E5EA); //
  @override
  Color colorN4 = const Color(0xFFD1D1D6); //
  @override
  Color colorN5 = const Color(0xFFC7C7CC); //
  @override
  Color colorN6 = const Color(0xFFAEAEB2); //
  @override
  Color colorN7 = const Color(0xFF8E8E93); //
  @override
  Color colorN8 = const Color(0xFF000000); //

  /// 字体大小

  @override
  double fontSize10 = 10; //
  @override
  double fontSize12 = 12; //
  @override
  double fontSize14 = 14; //
  @override
  double fontSize16 = 16; //
  @override
  double fontSize18 = 18; //
  @override
  double fontSize20 = 20; //
  @override
  double fontSize24 = 24; //
  @override
  double fontSize32 = 32; //

  /// 字体厚度
  @override
  FontWeight fontWeight300 = FontWeight.w300; //
  @override
  FontWeight fontWeight400 = FontWeight.w400; //
  @override
  FontWeight fontWeight500 = FontWeight.w500; //
  @override
  FontWeight fontWeight600 = FontWeight.w600; //
  @override
  FontWeight fontWeight700 = FontWeight.w700; //
  @override
  FontWeight fontWeight800 = FontWeight.w800; //

  /// 字体行高
  @override
  double lineHeight10 = 10; //
  @override
  double lineHeight12 = 12; //
  @override
  double lineHeight13 = 14; //
  @override
  double lineHeight16 = 16; //
  @override
  double lineHeight18 = 18; //
  @override
  double lineHeight20 = 20; //
  @override
  double lineHeight24 = 24; //
  @override
  double lineHeight28 = 28; //
  @override
  double lineHeight32 = 32; //
  @override
  double lineHeight40 = 40; //

  /// 边框尺寸
  @override
  double borderWidth = 0.5;

  /// 圆角
  @override
  double radius2 = 2; //
  @override
  double radius4 = 4; //
  @override
  double radius6 = 6; //
  @override
  double radius8 = 8; //
  @override
  double radius10 = 10; //
  @override
  double radius12 = 12; //
  @override
  double radius14 = 14; //
  @override
  double radius16 = 16; //

  /// 间隔
  @override
  double space2 = 2; //
  @override
  double space4 = 4; //
  @override
  double space6 = 6; //
  @override
  double space8 = 8; //
  @override
  double space10 = 10; //
  @override
  double space12 = 12; //
  @override
  double space14 = 14; //
  @override
  double space16 = 16; //
  @override
  double space18 = 18; //
  @override
  double space20 = 20; //
  @override
  double space24 = 24; //
  @override
  double space28 = 28; //
  @override
  double space32 = 32; //
  @override
  double space48 = 48; //
  @override
  double space56 = 56; //
  @override
  double space64 = 64; //

  /// 阴影
  @override
  Shadow shadow = const Shadow(
    color: Color(0x08000000),
    offset: Offset(0.0, 1.0),
    // blurRadius: 0.0,
  );

  /// 图标大小
  @override
  double iconSize8 = 8; //
  @override
  double iconSize10 = 10; //
  @override
  double iconSize12 = 12; //
  @override
  double iconSize16 = 16; //
  @override
  double iconSize20 = 20; //
  @override
  double iconSize24 = 24; //
  @override
  double iconSize32 = 32; //

  /// 初始化
  LightThemeConfig();
}
