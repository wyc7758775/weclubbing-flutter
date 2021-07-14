import 'package:com_weclubbing_vicpalm/commons/controllers/theme_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' as getX;

/// 颜色常量
class DSColors {
  final ThemeController _controller = Get.put(ThemeController());

  static final DSColors _singleton = DSColors._getInstance();

  ///
  factory DSColors() {
    return _singleton;
  }

  DSColors._getInstance();

  /// 主题操作相关颜色
  static late Color _primaryColor;

  ///
  static late Color _black;

  ///
  static late Color _black3;

  ///
  static late Color _black6;

  ///
  static late Color _black9;

  ///
  static late Color _black26;

  ///
  static late Color _color_27292B;

  ///
  static late Color _color_FF6300;

  ///
  static late Color _color_858C96;

  ///
  static late Color _white;

  ///
  static late Color _color_7EA4FC;

  ///
  static late Color _color_5ABDFF;

  ///
  static late Color _color_FFC637;

  ///
  static late Color _color_F5;

  ///
  static late Color _color_2F95FB;

  ///
  static late Color _red;

  ///
  static late Color _color_E5;

  ///
  static late Color _color_F8;

  ///
  static late Color _color_EE;

  ///
  static late Color _color_CC;

  static DSColors get singleton => _singleton;

  Color getBlue() {
    return isDark() ? const Color(0xFF2196F3) : const Color(0xFF2196F3);
  }

  Color getBlack() {
    return isDark() ? const Color(0xff000000) : const Color(0xffffffff);
  }

  Color getBlack3() {
    return isDark() ? const Color(0xff333333) : const Color(0xffdddddd);
  }

  Color getBlack6() {
    return isDark() ? const Color(0xff666666) : const Color(0xffbbbbbb);
  }

  Color getBlack9() {
    return isDark() ? const Color(0xff999999) : const Color(0xff888888);
  }

  Color getBlack26() {
    return isDark() ? const Color(0xffF4F4F4) : const Color(0x42000000);
  }

  Color getColor27292B() {
    return isDark() ? const Color(0xff27292B) : const Color(0xffdddddd);
  }

  Color getColorFF6300() {
    return isDark() ? const Color(0xffFF6300) : const Color(0xffFF6300);
  }

  Color getColor858C96() {
    return isDark() ? const Color(0xff858C96) : const Color(0xff858C96);
  }

  Color getWhite() {
    return isDark() ? const Color(0xffffffff) : const Color(0xff000000);
  }

  Color getColor7EA4FC() {
    return isDark() ? const Color(0xff7EA4FC) : const Color(0xff7EA4FC);
  }

  Color getColor5ABDFF() {
    return isDark() ? const Color(0xff5ABDFF) : const Color(0xff5ABDFF);
  }

  Color getColorFFC637() {
    return isDark() ? const Color(0xffFFC637) : const Color(0xffFFC637);
  }

  Color getColorF5() {
    return isDark() ? const Color(0xffF5F5F5) : const Color(0xffF5F5F5);
  }

  Color getColor2F95FB() {
    return isDark() ? const Color(0xff2F95FB) : const Color(0xff2F95FB);
  }

  Color getRed() {
    return isDark() ? Colors.red : Colors.red;
  }

  Color getColorE5() {
    return isDark() ? Color(0xffe5e5e5) : Color(0xffe5e5e5);
  }

  Color getColorEE() {
    return isDark() ? Color(0xffeeeeee) : Color(0xffeeeeee);
  }

  Color getColorCC() {
    return isDark() ? Color(0xffcccccc) : Color(0xffcccccc);
  }

  Color getColorF8() {
    return isDark() ? Color(0xffF8F8F8) : Color(0xffF8F8F8);
  }

  static bool isDark() {
    return Theme.of(getX.Get.context!).brightness == Brightness.dark;
  }

  static Color get black =>
      !isDark() ? const Color(0xff000000) : const Color(0xffffffff);

  static Color get black3 =>
      !isDark() ? const Color(0xff333333) : const Color(0xffdddddd);

  static Color get black6 =>
      !isDark() ? const Color(0xff666666) : const Color(0xffbbbbbb);

  static Color get black9 =>
      !isDark() ? const Color(0xff999999) : const Color(0xff888888);

  static Color get black26 =>
      !isDark() ? const Color(0xffF4F4F4) : const Color(0xff888888);

  static Color get color_27292B =>
      !isDark() ? const Color(0xff27292B) : const Color(0xffdddddd);

  static Color get color_FF6300 =>
      !isDark() ? const Color(0xffFF6300) : const Color(0xffFF6300);

  static Color get color_858C96 =>
      !isDark() ? const Color(0xff858C96) : const Color(0xff858C96);

  static Color get white =>
      !isDark() ? const Color(0xffffffff) : const Color(0xff000000);

  static Color get color_7EA4FC =>
      !isDark() ? const Color(0xff7EA4FC) : const Color(0xff7EA4FC);

  static Color get blue =>
      !isDark() ? const Color(0xFF2196F3) : const Color(0xFF2196F3);

  static Color get color_5ABDFF =>
      !isDark() ? const Color(0xff5ABDFF) : const Color(0xff5ABDFF);

  static Color get color_FFC637 =>
      !isDark() ? const Color(0xffFFC637) : const Color(0xffFFC637);

  static Color get color_F5 =>
      !isDark() ? const Color(0xffF5F5F5) : const Color(0xff0a0a0a);

  static Color get color_2F95FB =>
      !isDark() ? const Color(0xff2F95FB) : const Color(0xff2F95FB);

  static Color get red => !isDark() ? Colors.red : Colors.red;

  static Color get color_E5 =>
      !isDark() ? const Color(0xffe5e5e5) : const Color(0xffe5e5e5);

  static Color get color_F8 =>
      !isDark() ? const Color(0xffF8F8F8) : const Color(0xff080808);

  static Color get color_EE =>
      !isDark() ? const Color(0xffeeeeee) : const Color(0xff111111);

  static Color get color_CC =>
      !isDark() ? const Color(0xffcccccc) : const Color(0xff333333);

  static Color get primaryColor => Theme.of(getX.Get.context!).primaryColor;

  Color get whites => Theme.of(getX.Get.context!).brightness == Brightness.light
      ? Colors.green
      : Colors.red;

  Color getColors() {
    return Theme.of(getX.Get.context!).brightness == Brightness.light
        ? Colors.white
        : Colors.black;
  }
}
