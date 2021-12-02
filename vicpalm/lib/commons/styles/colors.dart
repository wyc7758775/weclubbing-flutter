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

  ///

  static DSColors get singleton => _singleton;

  /// 是否暗色
  static bool isDark() {
    return Theme.of(getX.Get.context!).brightness == Brightness.dark;
  }

  ///
  static Color get black =>
      !isDark() ? const Color(0xff000000) : const Color(0xffffffff);

  ///
  static Color get black3 =>
      !isDark() ? const Color(0xff27292B) : const Color(0xffD8B6B4);

  ///
  static Color get black6 =>
      !isDark() ? const Color(0xff858C96) : const Color(0xff7A7479);

  ///
  static Color get black9 =>
      !isDark() ? const Color(0xffABB1B8) : const Color(0xff655E57);

  ///
  static Color get black12 =>
      !isDark() ? const Color(0x1F000000) : const Color(0x1F000000);

  ///
  static Color get black26 =>
      !isDark() ? const Color(0xffF4F4F4) : const Color(0xff888888);

  ///
  static Color get color_27292B =>
      !isDark() ? const Color(0xff27292B) : const Color(0xffdddddd);

  ///
  static Color get color_FF6300 =>
      !isDark() ? const Color(0xffFF6300) : const Color(0xffFF6300);

  ///
  static Color get color_858C96 =>
      !isDark() ? const Color(0xff858C96) : const Color(0xff858C96);

  ///
  static Color get white =>
      !isDark() ? const Color(0xffffffff) : const Color(0xff000000);

  ///
  static Color get color_7EA4FC =>
      !isDark() ? const Color(0xff7EA4FC) : const Color(0xff7EA4FC);

  ///
  static Color get blue =>
      !isDark() ? const Color(0xFF2196F3) : const Color(0xFF2196F3);

  ///
  static Color get color_3970f7 =>
      !isDark() ? const Color(0xff3970f7) : const Color(0xff3970f7);

  ///
  static Color get color_728fc6 =>
      !isDark() ? const Color(0xff728fc6) : const Color(0xff728fc6);

  ///
  static Color get lightBlue50 =>
      !isDark() ? const Color(0x64E1F5FE) : const Color(0x64E1F5FE);

  ///
  static Color get color_5ABDFF =>
      !isDark() ? const Color(0xff5ABDFF) : const Color(0xff5ABDFF);

  ///
  static Color get color_FFB74D =>
      !isDark() ? const Color(0xffFFB74D) : const Color(0xffFFB74D);

  ///
  static Color get color_F8CA93 =>
      !isDark() ? const Color(0xffF8CA93) : const Color(0xffF8CA93);

  ///
  static Color get color_F5 =>
      !isDark() ? const Color(0xfff5f5f5) : const Color(0xff0a0a0a);

  ///
  static Color get color_2F95FB =>
      !isDark() ? const Color(0xff2F95FB) : const Color(0xff2F95FB);

  ///
  static Color get color_323a42 =>
      !isDark() ? const Color(0xff323a42) : const Color(0xff323a42);

  ///
  static Color get red => !isDark() ? Colors.red : Colors.red;

  ///
  static Color get red1 =>
      !isDark() ? const Color(0xffFF3954) : const Color(0xffFF3954);

  ///
  static Color get red2 =>
      !isDark() ? const Color(0xffff6767) : const Color(0xffff6767);

  ///
  static Color get color_E5 =>
      !isDark() ? const Color(0xffe5e5e5) : const Color(0xffe5e5e5);

  ///
  static Color get color_F8 =>
      !isDark() ? const Color(0xfff8f8f8) : const Color(0xff080808);

  ///
  static Color get color_EE =>
      !isDark() ? const Color(0xffeeeeee) : const Color(0xff111111);

  ///
  static Color get color_CC =>
      !isDark() ? const Color(0xffcccccc) : const Color(0xff333333);

  ///
  static Color get primaryColor => Theme.of(getX.Get.context!).primaryColor;

  ///
  static Color get color_9E =>
      !isDark() ? const Color(0xff9E9E9E) : const Color(0xff616161);

  ///
  static Color get color_FF3B30 =>
      !isDark() ? const Color(0xffFF3B30) : const Color(0xffFF3B30);

  ///
  static Color get color_d60048 =>
      !isDark() ? const Color(0xffd60048) : const Color(0xffd60048);

  ///
  static Color get color_ad4043 =>
      !isDark() ? const Color(0xffad4043) : const Color(0xffad4043);

  ///
  static Color get color_37424D =>
      !isDark() ? const Color(0xff37424D) : const Color(0xff37424D);

  ///
  static Color get color_F2 =>
      !isDark() ? const Color(0xffF2F2F2) : const Color(0xff0D0D0D);

  ///
  static Color get color_D8 =>
      !isDark() ? const Color(0xffD8D8D8) : const Color(0xff383838);

  static Color get yellow_600 =>
      !isDark() ? const Color(0xFFFDD835) : const Color(0xff383838);

  ///
  static Color get green => !isDark() ? Colors.green : Colors.green;

  ///
  static Color get color_21282f =>
      !isDark() ? const Color(0xff21282f) : const Color(0xff21282f);

  ///
  static Color get color_F75171 =>
      !isDark() ? const Color(0xFFF75171) : const Color(0xFFF75171);

  /// 很多tag用的背景浅浅浅蓝 0x112E6DFF: tag
  // ignore: non_constant_identifier_names
  static Color get tagBgColorSimple =>
      !isDark() ? const Color(0x112E6DFF) : const Color(0x112E6DFF);

  ///主题色（蓝色）
  static Color get main_color_blue =>
      !isDark() ? const Color(0xFF2E6DFF) : const Color(0xFF2E6DFF);

  ///页面背景颜色(灰色)
  static Color get page_bg_color =>
      !isDark() ? const Color(0xFFf8f8f8) : const Color(0xFFf8f8f8);

  /// create by 韦斌 on 2021/10/27 17:34
  /// 说明: 下划线颜色
  static Color get borderColor =>
      !isDark() ? const Color(0xFFF1F2F5) : const Color(0xFFF1F2F5);

  /// create by 韦斌 on 2021/11/1 11:07
  /// 说明:
  static Color get color_767676 =>
      !isDark() ? const Color(0xFF767676) : const Color(0xFF767676);

  /// create by 韦斌 on 2021/11/1 11:07
  /// 说明:
  static Color get color_494949 =>
      !isDark() ? const Color(0xFF494949) : const Color(0xFF494949);

  /// create by 韦斌 on 2021/11/1 11:07
  /// 说明:
  static Color get color_DADEE2 =>
      !isDark() ? const Color(0xFFDADEE2) : const Color(0xFFDADEE2);

  ///
  static Color get grey =>
      !isDark() ? const Color(0xAAB0B7FF) : const Color(0xFFAAB0B7);
}
