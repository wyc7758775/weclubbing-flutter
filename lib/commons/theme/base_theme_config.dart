// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';

/// 设计规范(抽象类)
abstract class BaseThemeConfig {
  /// 颜色
  Color colorBrand; // 主题色
  Color colorSuccess; // 通过色
  Color colorError; // 错误色
  Color colorWarn; // 警告色
  Color colorLink; // 链接色
  Color colorBackground; // 背景色

  /// 常用色
  Color colorN1; //
  Color colorN2; //
  Color colorN3; //
  Color colorN4; //
  Color colorN5; //
  Color colorN6; //
  Color colorN7; //
  Color colorN8; //

  /// 字体大小
  double fontSize10; //
  double fontSize12; //
  double fontSize14; //
  double fontSize16; //
  double fontSize18; //
  double fontSize20; //
  double fontSize24; //
  double fontSize32; //

  /// 字体厚度
  FontWeight fontWeight300; //
  FontWeight fontWeight400; //
  FontWeight fontWeight500; //
  FontWeight fontWeight600; //
  FontWeight fontWeight700; //
  FontWeight fontWeight800; //

  /// 字体行高
  double lineHeight10; //
  double lineHeight12; //
  double lineHeight13; //
  double lineHeight16; //
  double lineHeight18; //
  double lineHeight20; //
  double lineHeight24; //
  double lineHeight28; //
  double lineHeight32; //
  double lineHeight40; //

  /// 边框尺寸
  double borderWidth; //

  /// 圆角
  double radius2; //
  double radius4; //
  double radius6; //
  double radius8; //
  double radius10; //
  double radius12; //
  double radius14; //
  double radius16; //

  /// 间隔
  double space2; //
  double space4; //
  double space6; //
  double space8; //
  double space10; //
  double space12; //
  double space14; //
  double space16; //
  double space18; //
  double space20; //
  double space24; //
  double space28; //
  double space32; //
  double space48; //
  double space56; //
  double space64; //

  /// 阴影
  Shadow shadow;

  /// 图标大小
  double iconSize8; //
  double iconSize10; //
  double iconSize12; //
  double iconSize16; //
  double iconSize20; //
  double iconSize24; //
  double iconSize32; //
}
