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

  ///  FFFDD835
  static late Color _yellow600;

  ///
  static late Color _black;

  ///
  static late Color _lightBlue50;

  ///
  static late Color _black3;

  ///
  static late Color _black6;

  ///
  static late Color _black9;

  ///
  static late Color _black12;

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
  static late Color _color_FFB74D;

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
  static late Color _color_F2;

  ///
  static late Color _color_EE;

  ///
  static late Color _color_CC;

  ///
  static late Color _color_9E;

  ///
  static late Color _color_FF3B30;

  ///
  static late Color _color_green;

  ///
  static late Color _color_F8CA93;

  ///
  static late Color _color_D8;

  ///

  static DSColors get singleton => _singleton;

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

  static Color get black12 =>
      !isDark() ? const Color(0x1F000000) : const Color(0x1F000000);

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

  static Color get lightBlue50 =>
      !isDark() ? const Color(0x64E1F5FE) : const Color(0x64E1F5FE);

  static Color get color_5ABDFF =>
      !isDark() ? const Color(0xff5ABDFF) : const Color(0xff5ABDFF);

  static Color get color_FFB74D =>
      !isDark() ? const Color(0xffFFB74D) : const Color(0xffFFB74D);

  static Color get color_F8CA93 =>
      !isDark() ? const Color(0xffF8CA93) : const Color(0xffF8CA93);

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

  static Color get color_9E =>
      !isDark() ? const Color(0xff9E9E9E) : const Color(0xff616161);

  static Color get color_FF3B30 =>
      !isDark() ? const Color(0xffFF3B30) : const Color(0xffFF3B30);

  static Color get color_F2 =>
      !isDark() ? const Color(0xffF2F2F2) : const Color(0xff0D0D0D);

  static Color get color_D8 =>
      !isDark() ? const Color(0xffD8D8D8) : const Color(0xff383838);

  static Color get yellow_600 =>
      !isDark() ? const Color(0xFFFDD835) : const Color(0xff383838);

  static Color get green => !isDark() ? Colors.green : Colors.green;
}
