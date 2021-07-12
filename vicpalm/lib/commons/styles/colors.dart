
import 'package:flutter/material.dart';
import 'package:get/get.dart' as getX;

/// 颜色常量
class DSColors{

  static final DSColors _singleton = DSColors._getInstance();
  ///
  factory DSColors() {
    return _singleton;
  }

  DSColors._getInstance();

  /// 主题操作相关颜色
  static Color primaryColor = const Color(0xff2E6DFF);
  ///
  static Color black = Colors.black;
  ///
  static Color black3 = const Color(0xff333333);
  ///
  static Color black6 = const Color(0xff666666);
  ///
  static Color black9 = const Color(0xff999999);
  ///
  static Color color_27292B = const Color(0xff27292B);
  ///
  static Color color_FF6300 = const Color(0xffFF6300);
  ///
  static Color color_858C96 = const Color(0xff858C96);
  ///
  static Color white = Colors.white;
  ///
  static Color color_7EA4FC = const Color(0xff7EA4FC);
  ///
  static Color color_5ABDFF = const Color(0xff5ABDFF);
  ///
  static Color color_FFC637 = const Color(0xffFFC637);
  ///
  static Color color_F5 = const Color(0xffF5F5F5);
  ///
  static Color color_2F95FB = const Color(0xff2F95FB);
  ///
  static Color red = Colors.red;
  ///
  static Color color_E5 = const Color(0xffe5e5e5);
  ///
  static Color color_F8 = const Color(0xffF8F8F8);
  ///
  static Color color_EE = const Color(0xffeeeeee);
  ///
  static Color color_CC = const Color(0xffcccccc);

  
}
