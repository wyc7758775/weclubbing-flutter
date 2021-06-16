import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// 色系
@immutable
class DSColorSchemeData with Diagnosticable {
  /// 构造
  const DSColorSchemeData({
    required this.primary,
    required this.secondary,
    required this.gray,
    required this.gray_1,
    required this.gray_2,
    required this.gray_3,
    required this.gray_4,
    required this.black2,
    required this.black,
    required this.white,
    required this.red,
    required this.orange,
  });

  /// 亮色
  const DSColorSchemeData.light({
    this.primary = const Color(0xFF2E6DFF),
    this.secondary = const Color(0xFF5ABDFF),
    this.gray_4 = const Color(0xFFF8F8F8),
    this.gray_3 = const Color(0xFFF1F2F5),
    this.gray_2 = const Color(0xFFDADEE2),
    this.gray_1 = const Color(0xFFABB1B8),
    this.gray = const Color(0xFF858C96),
    this.black2 = const Color(0xFF27292B),
    this.black = const Color(0xFF000000),
    this.white = const Color(0xFFFFFFFF),
    this.red = const Color(0xFFFF3B30),
    this.orange = const Color(0xFFFF6300),
  });

  /// 暗色
  const DSColorSchemeData.dark({
    this.primary = const Color(0xFF2E6DFF),
    this.secondary = const Color(0xFF5ABDFF),
    this.gray_4 = const Color(0xFFF8F8F8),
    this.gray_3 = const Color(0xFFF1F2F5),
    this.gray_2 = const Color(0xFFDADEE2),
    this.gray_1 = const Color(0xFFABB1B8),
    this.gray = const Color(0xFF858C96),
    this.black2 = const Color(0xFF27292B),
    this.black = const Color(0xFF000000),
    this.white = const Color(0xFFFFFFFF),
    this.red = const Color(0xFFFF3B30),
    this.orange = const Color(0xFFFF6300),
  });

  /// 掌创人生默认色
  final Color primary;

  /// 掌创人生默认辅助色
  final Color secondary;

  /// 背景色
  final Color gray_4;

  /// 边框、线色
  final Color gray_3;

  /// 文字色，指 disable、提示文字等
  final Color gray_2;

  /// 文字色，指辅助、说明文字
  final Color gray_1;

  /// 文字色，指主文字2
  final Color gray;

  /// 文字色，指主文字1
  final Color black2;

  /// 黑色
  final Color black;

  /// 白色
  final Color white;

  /// 警示色，强调色，报错颜色
  final Color red;

  /// 辅助色，价格色，玩法tag色，品牌色
  final Color orange;

  /// 拷贝
  DSColorSchemeData copyWith({
    Color? primary,
    Color? secondary,
    Color? gray,
    Color? gray_1,
    Color? gray_2,
    Color? gray_3,
    Color? gray_4,
    Color? black2,
    Color? black,
    Color? white,
    Color? red,
    Color? orange,
  }) {
    return DSColorSchemeData(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      gray: gray ?? this.gray,
      gray_1: gray_1 ?? this.gray_1,
      gray_2: gray_2 ?? this.gray_2,
      gray_3: gray_3 ?? this.gray_3,
      gray_4: gray_4 ?? this.gray_4,
      black2: black2 ?? this.black2,
      black: black ?? this.black,
      white: white ?? this.white,
      red: red ?? this.red,
      orange: orange ?? this.orange,
    );
  }

  /// 合并
  DSColorSchemeData merge(DSColorSchemeData? other) {
    return copyWith(
      primary: other?.primary,
      secondary: other?.secondary,
      gray: other?.gray,
      gray_1: other?.gray_1,
      gray_2: other?.gray_2,
      gray_3: other?.gray_3,
      gray_4: other?.gray_4,
      black2: other?.black2,
      black: other?.black,
      white: other?.white,
      red: other?.red,
      orange: other?.orange,
    );
  }

  /// 线性插值
  static DSColorSchemeData lerp(
      DSColorSchemeData a, DSColorSchemeData b, double t) {
    return DSColorSchemeData(
      primary: Color.lerp(a.primary, b.primary, t)!,
      secondary: Color.lerp(a.secondary, b.secondary, t)!,
      gray: Color.lerp(a.gray, b.gray, t)!,
      gray_1: Color.lerp(a.gray_1, b.gray_1, t)!,
      gray_2: Color.lerp(a.gray_2, b.gray_2, t)!,
      gray_3: Color.lerp(a.gray_3, b.gray_3, t)!,
      gray_4: Color.lerp(a.gray_4, b.gray_4, t)!,
      black2: Color.lerp(a.black2, b.black2, t)!,
      black: Color.lerp(a.black, b.black, t)!,
      white: Color.lerp(a.white, b.white, t)!,
      red: Color.lerp(a.red, b.red, t)!,
      orange: Color.lerp(a.orange, b.orange, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSColorSchemeData &&
        other.primary == primary &&
        other.secondary == secondary &&
        other.gray == gray &&
        other.gray_1 == gray_1 &&
        other.gray_2 == gray_2 &&
        other.gray_3 == gray_3 &&
        other.gray_4 == gray_4 &&
        other.black2 == black2 &&
        other.black == black &&
        other.white == white &&
        other.red == red &&
        other.orange == orange;
  }

  @override
  int get hashCode {
    return hashValues(
      primary,
      secondary,
      gray,
      gray_1,
      gray_2,
      gray_3,
      gray_4,
      black2,
      black,
      white,
      red,
      orange,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    const DSColorSchemeData defaultScheme = DSColorSchemeData.light();
    properties.add(
        ColorProperty('primary', primary, defaultValue: defaultScheme.primary));
    properties.add(
        ColorProperty('primary', primary, defaultValue: defaultScheme.primary));
    properties.add(ColorProperty('secondary', secondary,
        defaultValue: defaultScheme.secondary));
    properties
        .add(ColorProperty('gray', gray, defaultValue: defaultScheme.gray));
    properties.add(
        ColorProperty('gray_1', gray_1, defaultValue: defaultScheme.gray_1));
    properties.add(
        ColorProperty('gray_2', gray_2, defaultValue: defaultScheme.gray_2));
    properties.add(
        ColorProperty('gray_3', gray_3, defaultValue: defaultScheme.gray_3));
    properties.add(
        ColorProperty('gray_4', gray_4, defaultValue: defaultScheme.gray_4));
    properties.add(
        ColorProperty('black2', black2, defaultValue: defaultScheme.black2));
    properties
        .add(ColorProperty('black', black, defaultValue: defaultScheme.black));
    properties
        .add(ColorProperty('white', white, defaultValue: defaultScheme.white));
    properties.add(ColorProperty('red', red, defaultValue: defaultScheme.red));
    properties.add(
        ColorProperty('orange', orange, defaultValue: defaultScheme.orange));
  }
}
