
import 'package:flutter/material.dart';

/// 颜色常量
class DSColors{

  static final DSColors _singleton = DSColors._getInstance();
  ///
  factory DSColors() {
    return _singleton;
  }

  DSColors._getInstance();

  /// 主题操作相关颜色
  static Color primaryColor = DSColors().getPrimaryColor();
  ///
  static Color black = DSColors().getWhite();
  ///
  static Color black3 = DSColors().getBlack3();
  ///
  static Color black6 = DSColors().getBlack6();
  ///
  static Color black9 = DSColors().getBlack9();
  ///
  static Color color_27292B = DSColors().getColor27292B();
  ///
  static Color color_FF6300 = DSColors().getColorFF6300();
  ///
  static Color color_858C96 = DSColors().getColor858C96();
  ///
  static Color white = DSColors().getWhite();
  ///
  static Color color_7EA4FC = DSColors().getColor7EA4FC();
  ///
  static Color color_5ABDFF = DSColors().getColor5ABDFF();
  ///
  static Color color_FFC637 = DSColors().getColorFFC637();
  ///
  static Color color_F5 = DSColors().getColorF5();
  ///
  static Color color_2F95FB = DSColors().getColor2F95FB();
  ///
  static Color red = DSColors().getRed();
  ///
  static Color color_E5 = DSColors().getColorE5();
  ///
  static Color color_F8 = DSColors().getColorF8();
  ///
  static Color color_EE = DSColors().getColorEE();
  ///
  static Color color_CC = DSColors().getColorCC();

  /// 是否暗色
  bool _isLight = true;

  bool get isLight => _isLight;

  set lignt(bool value) {
    _isLight = value;
  }

  /// 主题颜色
  Color? _themeColor;

  set themeColor(Color value) {
    _themeColor = value;
  }

  Color getPrimaryColor(){
    // return _themeColor ?? (_isLight ? const Color(0xff2E6DFF) : const Color(0xff2E6DFF));
    return _themeColor ?? const Color(0xff2E6DFF);
  }

  Color getBlack(){
    return _isLight ? const Color(0xff000000) : const Color(0xffffffff);
  }

  Color getBlack3(){
    return _isLight ? const Color(0xff333333) : const Color(0xffdddddd);
  }

  Color getBlack6(){
    return _isLight ? const Color(0xff666666) : const Color(0xffbbbbbb);
  }

  Color getBlack9(){
    return _isLight ? const Color(0xff999999) : const Color(0xff888888);
  }

  Color getColor27292B(){
    return _isLight ? const Color(0xff27292B) : const Color(0xffdddddd);
  }

  Color getColorFF6300(){
    return _isLight ? const Color(0xffFF6300) : const Color(0xffFF6300);
  }

  Color getColor858C96(){
    return _isLight ? const Color(0xff858C96) : const Color(0xff858C96);
  }

  Color getWhite(){
    return _isLight ? const Color(0xffffffff) : const Color(0xff000000);
  }

  Color getColor7EA4FC(){
    return _isLight ? const Color(0xff7EA4FC) : const Color(0xff7EA4FC);
  }

  Color getColor5ABDFF(){
    return _isLight ? const Color(0xff5ABDFF) : const Color(0xff5ABDFF);
  }

  Color getColorFFC637(){
    return _isLight ? const Color(0xffFFC637) : const Color(0xffFFC637);
  }

  Color getColorF5(){
    return _isLight ? const Color(0xffF5F5F5) : const Color(0xffF5F5F5);
  }

  Color getColor2F95FB(){
    return _isLight ? const Color(0xff2F95FB) : const Color(0xff2F95FB);
  }

  Color getRed(){
    return _isLight ? Colors.red : Colors.red;
  }

  Color getColorE5(){
    return _isLight ? Color(0xffe5e5e5) : Color(0xffe5e5e5);
  }

  Color getColorEE(){
    return _isLight ? Color(0xffeeeeee) : Color(0xffeeeeee);
  }

  Color getColorCC(){
    return _isLight ? Color(0xffcccccc) : Color(0xffcccccc);
  }

  Color getColorF8(){
    return _isLight ? Color(0xffF8F8F8) : Color(0xffF8F8F8);
  }

}
