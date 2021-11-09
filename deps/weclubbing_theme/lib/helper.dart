part of 'weclubbing_theme.dart';

/// context 扩展
extension WBThemeContextExtension on BuildContext {
  /// 上下文主题
  WBThemeData get theme => WBTheme.of(this);

  WBAdapter get adapter => WBAdapter();

  /// 上下文文本主题
  WBTypographyData get typography => theme.typography;

  /// 28
  TextStyle get t28 => typography.size1;

  /// 26
  TextStyle get t26 => typography.size2;

  /// 24
  TextStyle get t24 => typography.size3;

  /// 22
  TextStyle get t22 => typography.size4;

  /// 18
  TextStyle get t18 => typography.size5;

  /// 17
  TextStyle get t17 => typography.size6;

  /// 16
  TextStyle get t16 => typography.size7;

  /// 15
  TextStyle get t15 => typography.size8;

  /// 14
  TextStyle get t14 => typography.size9;

  /// 13
  TextStyle get t13 => typography.size10;

  /// 12
  TextStyle get t12 => typography.size11;

  /// 11
  TextStyle get t11 => typography.size12;

  /// 适配字体样式
  TextStyle adaptTextStyle(num size) =>
      t16.copyWith(fontSize: size.adaptFontSize);

  /// 上下文色系主题
  WBColorSchemeData get colorScheme => theme.colorScheme;

  /// Color(0xE6000000) 黑色 透明度 90%
  Color get color_black_90 => colorScheme.color_black_90;

  /// Color(0xCC000000)
  Color get color_black_80 => colorScheme.color_black_80;

  /// Color(0xB3000000)
  Color get color_black_70 => colorScheme.color_black_70;

  /// Color(0x99000000)
  Color get color_black_60 => colorScheme.color_black_60;

  /// Color(0x80000000)
  Color get color_black_50 => colorScheme.color_black_50;

  /// Color(0x66000000)
  Color get color_black_40 => colorScheme.color_black_40;

  /// Color(0xFF2E6DFF)
  Color get color_2e6dff => colorScheme.color_2e6dff;

  /// Color(0xFF2E6DFF)
  Color get color_primary => colorScheme.color_primary;

  /// Color(0xFF5ABDFF)
  Color get color_5abdff => colorScheme.color_5abdff;

  /// Color(0xFF5ABDFF)
  Color get color_primary2 => colorScheme.color_primary2;

  /// Color(0xFFFF6300)
  Color get color_ff6300 => colorScheme.color_ff6300;

  /// Color(0xFFFF6300)
  Color get color_orange => colorScheme.color_orange;

  /// Color(0xFFFF3B30)
  Color get color_ff3b30 => colorScheme.color_ff3b30;

  /// Color(0xFFFF3B30)
  Color get color_red => colorScheme.color_red;

  /// Color(0xFF000000)
  Color get color_000000 => colorScheme.color_000000;

  /// Color(0xFF000000)
  Color get color_black => colorScheme.color_black;

  /// Color(0xFF27292B)
  Color get color_27292b => colorScheme.color_27292b;

  /// Color(0xFF27292B)
  Color get color_grey1 => colorScheme.color_grey1;

  /// Color(0xFF858C96)
  Color get color_858c96 => colorScheme.color_858c96;

  /// Color(0xFF858C96)
  Color get color_grey2 => colorScheme.color_grey2;

  /// Color(0xFFABB1B8)
  Color get color_abb1b8 => colorScheme.color_abb1b8;

  /// Color(0xFF858C96)
  Color get color_grey3 => colorScheme.color_grey3;

  /// Color(0xFFDADEE2)
  Color get color_dadee2 => colorScheme.color_dadee2;

  /// Color(0xFFDADEE2)
  Color get color_grey4 => colorScheme.color_grey4;

  /// Color(0xFFF1F2F5)
  Color get color_f1f2f5 => colorScheme.color_f1f2f5;

  /// Color(0xFFDADEE2)
  Color get color_grey5 => colorScheme.color_grey5;

  /// Color(0xFFF8F8F8)
  Color get color_f8f8f8 => colorScheme.color_f8f8f8;

  /// Color(0xFFF8F8F8)
  Color get color_grey6 => colorScheme.color_grey6;

  /// Color(0xFFF8F8F8)
  Color get color_bg => colorScheme.color_bg;

  /// Color(0xFFFFFFFF)
  Color get color_ffffff => colorScheme.color_ffffff;

  /// Color(0xFFFFFFFF)
  Color get color_grey7 => colorScheme.color_grey7;

  /// Color(0xFFFFFFFF)
  Color get color_white => colorScheme.color_white;

  /// Color(0x242E6DFF) 透明度 14%
  Color get color_2e6dff_14 => colorScheme.color_2e6dff_14;

  /// Color(0x242E6DFF) 透明度 14%
  Color get color_primary_14 => colorScheme.color_primary_14;

  /// Color(0x24FF6300) 透明度 14%
  Color get color_ff6300_14 => colorScheme.color_ff6300_14;

  /// Color(0x24FF6300) 透明度 14%
  Color get color_orange_14 => colorScheme.color_orange_14;

  /// Shadow(
  ///   color: Color(0x1F27292B),
  ///   offset: Offset(0, 4),
  ///   blurRadius: 16,
  /// )
  Shadow get shadow => colorScheme.shadow;

  /// 上下文间距主题
  WBSizeData get size => theme.size;

  /// 圆角 4
  BorderRadius get borderAll4 => BorderRadius.circular(size.radius4);

  /// 圆角 8
  BorderRadius get borderAll8 => BorderRadius.circular(size.radius8);

  /// 圆角 12
  BorderRadius get borderAll12 => BorderRadius.circular(size.radius12);
}

/// context 扩展
extension WBThemeNumExtension on num {
  /// 适配字体大小
  double get adaptFontSize => WBAdapter().adaptFontSize(this);
}

/// context 扩展
extension WBThemeTextStyleExtension on TextStyle {
  /// 字体粗细 400
  TextStyle get fw400 => copyWith(fontWeight: FontWeight.w400);

  /// 字体粗细 500
  TextStyle get fw500 => copyWith(fontWeight: FontWeight.w500);

  /// 字体粗细 600
  TextStyle get fw600 => copyWith(fontWeight: FontWeight.w600);
}
