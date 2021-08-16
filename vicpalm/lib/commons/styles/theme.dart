import 'package:flutter/material.dart';

/// 自定义规范
class CustomTheme {
  ///
  static const primary = Color(0xFF2E6DFF);

  ///
  static const secondary = Color(0xFF5ABDFF);

  ///
  static const gray_4 = Color(0xFFF8F8F8);

  ///
  static const gray_3 = Color(0xFFF1F2F5);

  ///
  static const gray_2 = Color(0xFFDADEE2);

  ///
  static const gray_1 = Color(0xFFABB1B8);

  ///
  static const gray = Color(0xFF858C96);

  ///
  static const black2 = Color(0xFF27292B);

  ///
  static const black = Color(0xFF000000);

  ///
  static const white = Color(0xFFFFFFFF);

  ///
  static const red = Color(0xFFFF3B30);

  ///
  static const orange = Color(0xFFFF6300);

  ///
  static const naviBarTitleColor = Color(0xFF37424D);

  ///
  static const fontFamily = 'PingFang SC';

  ///
  static const fontSize10 = 10.0;

  ///
  static const fontSize11 = 11.0;

  ///
  static const fontSize12 = 12.0;

  ///
  static const fontSize13 = 13.0;

  ///
  static const fontSize14 = 14.0;

  ///
  static const fontSize15 = 15.0;

  ///
  static const fontSize16 = 16.0;

  ///
  static const fontSize18 = 18.0;

  ///
  static const fontSize30 = 30.0;

  ///
  static const fontWeightMedium = FontWeight.w500;

  ///
  static const fontWeightBold = FontWeight.w600;

  ///
  static const fontWeightLgBold = FontWeight.w700;

  ///
  static const lineHeight15 = 15;

  ///
  static const lineHeight17 = 17;

  ///
  static const lineHeight20 = 20;

  ///
  static const lineHeight22 = 22;

  ///
  static const lineHeight24 = 24;

  ///
  static const largeRadius = 12;

  ///
  static const mediumRadius = 8;

  ///
  static const smallRadius = 4;

  ///
  static const shadow = Shadow(
    color: Color(0x1F27292B),
    offset: Offset(0.0, 4.0),
    blurRadius: 16.0,
  );

  ///
  static const space2 = 2.0;

  ///
  static const space4 = 4.0;

  ///
  static const space8 = 8.0;

  ///
  static const space12 = 12.0;

  ///
  static const space16 = 16.0;

  ///
  static const space24 = 24.0;

  ///
  static const borderWidthBase = 1.0;

  ///
  static const borderWidthHairline = 0.5;

  ///
  static const largeTitle = TextStyle(
    debugLabel: 'custom theme text styles largeTitle',
    fontFamily: CustomTheme.fontFamily,
    // height: CustomTheme.lineHeight24 / CustomTheme.fontSize18,
    fontSize: CustomTheme.fontSize18,
    fontWeight: CustomTheme.fontWeightBold,
    color: CustomTheme.black2,
    // inherit: false,
  );

  ///
  static const title1 = TextStyle(
    debugLabel: 'custom theme text styles title1',
    fontFamily: CustomTheme.fontFamily,
    // height: CustomTheme.lineHeight24 / CustomTheme.fontSize18,
    fontSize: CustomTheme.fontSize18,
    fontWeight: CustomTheme.fontWeightMedium,
    color: CustomTheme.black2,
    // inherit: false,
  );

  ///
  static const title2 = TextStyle(
    debugLabel: 'custom theme text styles title2',
    fontFamily: CustomTheme.fontFamily,
    // height: CustomTheme.lineHeight24 / CustomTheme.fontSize15,
    fontSize: CustomTheme.fontSize15,
    fontWeight: CustomTheme.fontWeightBold,
    color: CustomTheme.black2,
    // inherit: false,
  );

  ///
  static const title3 = TextStyle(
    debugLabel: 'custom theme text styles title3',
    fontFamily: CustomTheme.fontFamily,
    // height: CustomTheme.lineHeight24 / CustomTheme.fontSize15,
    fontSize: CustomTheme.fontSize15,
    fontWeight: CustomTheme.fontWeightMedium,
    color: CustomTheme.black2,
    // inherit: false,
  );

  ///
  static const title4 = TextStyle(
    debugLabel: 'custom theme text styles title4',
    fontFamily: CustomTheme.fontFamily,
    // height: CustomTheme.lineHeight24 / CustomTheme.fontSize14,
    fontSize: CustomTheme.fontSize14,
    fontWeight: CustomTheme.fontWeightBold,
    color: CustomTheme.black2,
    // inherit: false,
  );

  ///
  static const title5 = TextStyle(
    debugLabel: 'custom theme text styles title5',
    fontFamily: CustomTheme.fontFamily,
    // height: CustomTheme.lineHeight24 / CustomTheme.fontSize14,
    fontSize: CustomTheme.fontSize14,
    fontWeight: CustomTheme.fontWeightMedium,
    color: CustomTheme.black2,
    // inherit: false,
  );

  ///
  static const headline = TextStyle(
    debugLabel: 'custom theme text styles headline',
    fontFamily: CustomTheme.fontFamily,
    // height: CustomTheme.lineHeight22 / CustomTheme.fontSize13,
    fontSize: CustomTheme.fontSize13,
    fontWeight: CustomTheme.fontWeightBold,
    color: CustomTheme.black2,
    // inherit: false,
  );

  ///
  static const body = TextStyle(
    debugLabel: 'custom theme text styles body',
    fontFamily: CustomTheme.fontFamily,
    // height: CustomTheme.lineHeight22 / CustomTheme.fontSize13,
    fontSize: CustomTheme.fontSize13,
    fontWeight: CustomTheme.fontWeightMedium,
    color: CustomTheme.black2,
    // inherit: false,
  );

  ///
  static const callout = TextStyle(
    debugLabel: 'custom theme text styles callout',
    fontFamily: CustomTheme.fontFamily,
    // height: CustomTheme.lineHeight20 / CustomTheme.fontSize12,
    fontSize: CustomTheme.fontSize12,
    fontWeight: CustomTheme.fontWeightBold,
    color: CustomTheme.black2,
    // inherit: false,
  );

  ///
  static const subheadline = TextStyle(
    debugLabel: 'custom theme text styles subheadline',
    fontFamily: CustomTheme.fontFamily,
    // height: CustomTheme.lineHeight20 / CustomTheme.fontSize12,
    fontSize: CustomTheme.fontSize12,
    fontWeight: CustomTheme.fontWeightMedium,
    color: CustomTheme.black2,
    // inherit: false,
  );

  ///
  static const footnote = TextStyle(
    debugLabel: 'custom theme text styles footnote',
    fontFamily: CustomTheme.fontFamily,
    // height: CustomTheme.lineHeight17 / CustomTheme.fontSize11,
    fontSize: CustomTheme.fontSize11,
    fontWeight: CustomTheme.fontWeightBold,
    color: CustomTheme.black2,
    // inherit: false,
  );

  ///
  static const caption1 = TextStyle(
    debugLabel: 'custom theme text styles caption1',
    fontFamily: CustomTheme.fontFamily,
    // height: CustomTheme.lineHeight17 / CustomTheme.fontSize11,
    fontSize: CustomTheme.fontSize11,
    fontWeight: CustomTheme.fontWeightMedium,
    color: CustomTheme.black2,
    // inherit: false,
  );

  ///
  static const caption2 = TextStyle(
    debugLabel: 'custom theme text styles caption2',
    fontFamily: CustomTheme.fontFamily,
    // height: CustomTheme.lineHeight15 / CustomTheme.fontSize10,
    fontSize: CustomTheme.fontSize10,
    fontWeight: CustomTheme.fontWeightMedium,
    color: CustomTheme.black2,
    // inherit: false,
  );
}
