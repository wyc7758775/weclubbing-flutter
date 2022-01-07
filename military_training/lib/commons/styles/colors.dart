import 'package:flutter/material.dart';

/// 颜色常量
class DSColors {
  static final DSColors _singleton = DSColors._getInstance();

  ///
  factory DSColors() {
    return _singleton;
  }

  DSColors._getInstance();

  ///
  void init(BuildContext context) {
    isDark = Theme.of(context).brightness == Brightness.dark;
  }

  ///
  static bool isDark = false;

  ///
  static DSColors get singleton => _singleton;

  ///
  static Color get black =>
      !isDark ? const Color(0xff000000) : const Color(0xffffffff);

  ///
  static Color get black3 =>
      !isDark ? const Color(0xff333333) : const Color(0xffcccccc);

  ///
  static Color get black6 =>
      !isDark ? const Color(0xff666666) : const Color(0xff999999);

  ///
  static Color get black9 =>
      !isDark ? const Color(0xff999999) : const Color(0xff666666);

  ///
  static Color get white =>
      !isDark ? const Color(0xffffffff) : const Color(0xff000000);

  ///
  static Color get transparent =>
      !isDark ? const Color(0xff999999) : const Color(0xff666666);

  ///
  static Color get maskBg =>
      !isDark ? const Color(0x15000000) : const Color(0x15ffffff);

  ///
  static Color get title =>
      !isDark ? const Color(0xff27292B) : const Color(0xffd8d6d4);

  ///
  static Color get subTitle =>
      !isDark ? const Color(0xff858C96) : const Color(0xff7a7369);

  ///
  static Color get describe =>
      !isDark ? const Color(0xffABB1B8) : const Color(0xff544e47);

  ///
  static Color get f2 =>
      !isDark ? const Color(0xfff2f2f2) : const Color(0xff0d0d0d);

  ///
  static Color get f8 =>
      !isDark ? const Color(0xfff8f8f8) : const Color(0xff080808);

  ///
  static Color get ee =>
      !isDark ? const Color(0xffeeeeee) : const Color(0xff111111);

  ///
  static Color get color_80 =>
      !isDark ? const Color(0xff808080) : const Color(0xff7f7f7f);

  ///
  static Color get primaryColor =>
      !isDark ? const Color(0xffcc4538) : const Color(0xffcc4538);

  ///
  static Color get red1 => const Color(0xffFFE9E9);

  ///
  static Color get divider =>
      !isDark ? const Color(0xfff1f2f5) : const Color(0xff0e0d0a);

  ///
  // ignore: non_constant_identifier_names
  static Color get color_fff4ee => const Color(0xfffff4ee);

  ///
  // ignore: non_constant_identifier_names
  static Color get color_f7d9c6 => const Color(0xfff7d9c6);

  ///
  static Color get color_906750 => const Color(0xff906750);

  ///
  // ignore: non_constant_identifier_names
  static Color get color_fff0e3 => const Color(0xfffff0e3);

  ///
  // ignore: non_constant_identifier_names
  static Color get color_dadee2 => const Color(0xffdadee2);

  ///
  // ignore: non_constant_identifier_names
  static Color get color_ebedf9 => const Color(0xffEBEDF9);

  ///
  // ignore: non_constant_identifier_names
  static Color get color_faf7f2 => const Color(0xffFAF7F2);
}
