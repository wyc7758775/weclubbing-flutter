// ignore_for_file: non_constant_identifier_names

part of 'weclubbing_theme.dart';

/// context 扩展
extension WBThemeContextExtension on BuildContext {
  /// 上下文主题
  WBThemeData get theme => WBTheme.of(this);

  /// 上下文主题
  WBThemeData get wbTheme => theme;

  /// 适配器
  WBAdapter get adapter => WBAdapter();

  /// 适配器
  WBAdapter get wbAdapter => adapter;

  /// 上下文文本主题
  WBTypographyData get typography => theme.typography;

  /// 上下文文本主题
  WBTypographyData get wbTypography => typography;

  /// 28
  TextStyle get t28 => typography.t28;

  /// 26
  TextStyle get t26 => typography.t26;

  /// 24
  TextStyle get t24 => typography.t24;

  /// 22
  TextStyle get t22 => typography.t22;

  /// 18
  TextStyle get t18 => typography.t18;

  /// 17
  TextStyle get t17 => typography.t17;

  /// 16
  TextStyle get t16 => typography.t16;

  /// 15
  TextStyle get t15 => typography.t15;

  /// 14
  TextStyle get t14 => typography.t14;

  /// 13
  TextStyle get t13 => typography.t13;

  /// 12
  TextStyle get t12 => typography.t12;

  /// 11
  TextStyle get t11 => typography.t11;

  /// 适配字体样式
  TextStyle adaptTextStyle(num size) =>
      t16.copyWith(fontSize: size.adaptFontSize);

  /// 上下文色系主题
  WBColorSchemeData get colorScheme => theme.colorScheme;

  /// 上下文色系主题
  WBColorSchemeData get wbColorScheme => colorScheme;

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

  /// [BoxShadow]
  BoxShadow get boxShadow => BoxShadow(
        color: shadow.color,
        offset: shadow.offset,
        blurRadius: shadow.blurRadius,
      );

  ///
  Shadow get wbShadow => shadow;

  ///
  BoxShadow get wbBoxShadow => boxShadow;

  /// 上下文间距主题
  WBSizeData get wbSize => theme.size;

  /// 圆角 4
  BorderRadius get borderAll4 => BorderRadius.circular(wbSize.radius4);

  /// 圆角 8
  BorderRadius get borderAll8 => BorderRadius.circular(wbSize.radius8);

  /// 圆角 12
  BorderRadius get borderAll12 => BorderRadius.circular(wbSize.radius12);
}

/// context 扩展
extension WBThemeNumExtension on num {
  /// 适配字体大小
  double get adaptFontSize => WBAdapter().adaptFontSize(this);
}

/// context 扩展
extension WBThemeTextStyleExtension on TextStyle {
  /// 是否已适配字体样式
  /// 若为已适配字体样式
  /// 则在[fontFamily]包含[wbTypographyFontFamily]
  /// 且[fontFamilyFallback]中包含[wbTypographyFontFamily]
  bool get isAdaptedTextStyle =>
      fontFamily != null &&
      fontFamily!.contains(wbTypographyFontPackage) &&
      fontFamilyFallback != null &&
      fontFamilyFallback!.contains(wbTypographyFontFamily);

  /// 适配字体样式
  TextStyle get adaptTextStyle {
    if (!isAdaptedTextStyle) {
      TextStyle _style = copyWith(
        fontFamily: wbTypographyFontFamily,
        package: wbTypographyFontPackage,
        fontSize: fontSize?.adaptFontSize,
        fontFamilyFallback: [
          wbTypographyFontFamily,
          ...(fontFamilyFallback ?? [])
        ],
      );
      if (_style.fontWeight != null) {
        _style = _style.setFW(_style.fontWeight!);
      }
      return _style;
    }
    return this;
  }

  /// 字体粗细
  TextStyle setFW(FontWeight fw) {
    String _fontFamily = wbTypographyFontFamily;
    switch (fw) {
      case FontWeight.w100:
      case FontWeight.w200:
        _fontFamily = 'HarmonyOS_Sans_SC_Thin';
        break;
      case FontWeight.w300:
        _fontFamily = 'HarmonyOS_Sans_SC_Light';
        break;
      case FontWeight.w400:
        _fontFamily = 'HarmonyOS_Sans_SC_Regular';
        break;
      case FontWeight.w500:
        _fontFamily = 'HarmonyOS_Sans_SC_Medium';
        break;
      case FontWeight.w600:
        _fontFamily = 'HarmonyOS_Sans_SC_Bold';
        break;
      case FontWeight.w700:
      case FontWeight.w800:
      case FontWeight.w900:
        _fontFamily = 'HarmonyOS_Sans_SC_Black';
        break;
      default:
        break;
    }
    return merge(
      TextStyle(
        fontFamily: _fontFamily,
        package: wbTypographyFontPackage,
      ),
    ).copyWith(fontWeight: fw);
  }

  /// 字体粗细 100
  TextStyle get fw100 => setFW(FontWeight.w100);

  /// 字体粗细 200
  TextStyle get fw200 => setFW(FontWeight.w200);

  /// 字体粗细 300
  TextStyle get fw300 => setFW(FontWeight.w300);

  /// 字体粗细 400
  TextStyle get fw400 => setFW(FontWeight.w400);

  /// 字体粗细 500
  TextStyle get fw500 => setFW(FontWeight.w500);

  /// 字体粗细 600
  TextStyle get fw600 => setFW(FontWeight.w600);

  /// 字体粗细 700
  TextStyle get fw700 => setFW(FontWeight.w700);

  /// 字体粗细 800
  TextStyle get fw800 => setFW(FontWeight.w800);

  /// 字体粗细 900
  TextStyle get fw900 => setFW(FontWeight.w900);

  /// 极细体
  TextStyle get thin => fw200;

  /// 细体
  TextStyle get light => fw300;

  /// 常规体
  TextStyle get regular => fw400;

  /// 常规体
  TextStyle get normal => fw400;

  /// 中粗体
  TextStyle get medium => fw500;

  /// 粗体
  TextStyle get bold => fw600;

  /// 极粗体
  TextStyle get black => fw700;

  /// 颜色
  TextStyle setColor(Color color) => copyWith(color: color);

  /// Color(0xE6000000) 黑色 透明度 90%
  TextStyle color_black_90(BuildContext context) =>
      setColor(context.color_black_90);

  /// Color(0xCC000000)
  TextStyle color_black_80(BuildContext context) =>
      setColor(context.color_black_80);

  /// Color(0xB3000000)
  TextStyle color_black_70(BuildContext context) =>
      setColor(context.color_black_70);

  /// Color(0x99000000)
  TextStyle color_black_60(BuildContext context) =>
      setColor(context.color_black_60);

  /// Color(0x80000000)
  TextStyle color_black_50(BuildContext context) =>
      setColor(context.color_black_50);

  /// Color(0x66000000)
  TextStyle color_black_40(BuildContext context) =>
      setColor(context.color_black_40);

  /// Color(0xFF2E6DFF)
  TextStyle color_2e6dff(BuildContext context) =>
      setColor(context.color_2e6dff);

  /// Color(0xFF2E6DFF)
  TextStyle color_primary(BuildContext context) =>
      setColor(context.color_primary);

  /// Color(0xFF5ABDFF)
  TextStyle color_5abdff(BuildContext context) =>
      setColor(context.color_5abdff);

  /// Color(0xFF5ABDFF)
  TextStyle color_primary2(BuildContext context) =>
      setColor(context.color_primary2);

  /// Color(0xFFFF6300)
  TextStyle color_ff6300(BuildContext context) =>
      setColor(context.color_ff6300);

  /// Color(0xFFFF6300)
  TextStyle color_orange(BuildContext context) =>
      setColor(context.color_orange);

  /// Color(0xFFFF3B30)
  TextStyle color_ff3b30(BuildContext context) =>
      setColor(context.color_ff3b30);

  /// Color(0xFFFF3B30)
  TextStyle color_red(BuildContext context) => setColor(context.color_red);

  /// Color(0xFF000000)
  TextStyle color_000000(BuildContext context) =>
      setColor(context.color_000000);

  /// Color(0xFF000000)
  TextStyle color_black(BuildContext context) => setColor(context.color_black);

  /// Color(0xFF27292B)
  TextStyle color_27292b(BuildContext context) =>
      setColor(context.color_27292b);

  /// Color(0xFF27292B)
  TextStyle color_grey1(BuildContext context) => setColor(context.color_grey1);

  /// Color(0xFF858C96)
  TextStyle color_858c96(BuildContext context) =>
      setColor(context.color_858c96);

  /// Color(0xFF858C96)
  TextStyle color_grey2(BuildContext context) => setColor(context.color_grey2);

  /// Color(0xFFABB1B8)
  TextStyle color_abb1b8(BuildContext context) =>
      setColor(context.color_abb1b8);

  /// Color(0xFF858C96)
  TextStyle color_grey3(BuildContext context) => setColor(context.color_grey3);

  /// Color(0xFFDADEE2)
  TextStyle color_dadee2(BuildContext context) =>
      setColor(context.color_dadee2);

  /// Color(0xFFDADEE2)
  TextStyle color_grey4(BuildContext context) => setColor(context.color_grey4);

  /// Color(0xFFF1F2F5)
  TextStyle color_f1f2f5(BuildContext context) =>
      setColor(context.color_f1f2f5);

  /// Color(0xFFDADEE2)
  TextStyle color_grey5(BuildContext context) => setColor(context.color_grey5);

  /// Color(0xFFF8F8F8)
  TextStyle color_f8f8f8(BuildContext context) =>
      setColor(context.color_f8f8f8);

  /// Color(0xFFF8F8F8)
  TextStyle color_grey6(BuildContext context) => setColor(context.color_grey6);

  /// Color(0xFFF8F8F8)
  TextStyle color_bg(BuildContext context) => setColor(context.color_bg);

  /// Color(0xFFFFFFFF)
  TextStyle color_ffffff(BuildContext context) =>
      setColor(context.color_ffffff);

  /// Color(0xFFFFFFFF)
  TextStyle color_grey7(BuildContext context) => setColor(context.color_grey7);

  /// Color(0xFFFFFFFF)
  TextStyle color_white(BuildContext context) => setColor(context.color_white);

  /// Color(0x242E6DFF) 透明度 14%
  TextStyle color_2e6dff_14(BuildContext context) =>
      setColor(context.color_2e6dff_14);

  /// Color(0x242E6DFF) 透明度 14%
  TextStyle color_primary_14(BuildContext context) =>
      setColor(context.color_primary_14);

  /// Color(0x24FF6300) 透明度 14%
  TextStyle color_ff6300_14(BuildContext context) =>
      setColor(context.color_ff6300_14);

  /// Color(0x24FF6300) 透明度 14%
  TextStyle color_orange_14(BuildContext context) =>
      setColor(context.color_orange_14);
}
