// ignore_for_file: non_constant_identifier_names

part of 'weclubbing_theme.dart';

/// 色系
@immutable
class WBColorSchemeData with Diagnosticable {
  /// 构造
  factory WBColorSchemeData({
    Color? c_0_0,
    Color? c_0_1,
    Color? c_0_2,
    Color? c_0_3,
    Color? c_0_4,
    Color? c_0_5,
    Color? c_1_0,
    Color? c_2_0,
    Color? c_2_1,
    Color? c_3_0,
    Color? c_8_0,
    Color? c_8_1,
    Color? c_8_2,
    Color? c_8_3,
    Color? c_8_4,
    Color? c_8_5,
    Color? c_8_6,
    Color? c_8_7,
    Color? c_9_0,
    Color? c_9_1,
    Shadow? shadow,
  }) =>
      WBColorSchemeData.light();

  /// 亮色
  factory WBColorSchemeData.light() => const WBColorSchemeData._(
        c_0_0: Color(0xE6000000),
        c_0_1: Color(0xCC000000),
        c_0_2: Color(0xB3000000),
        c_0_3: Color(0x99000000),
        c_0_4: Color(0x80000000),
        c_0_5: Color(0x66000000),
        c_1_0: Color(0xFF2E6DFF),
        c_2_0: Color(0xFF5ABDFF),
        c_2_1: Color(0xFFFF6300),
        c_3_0: Color(0xFFFF3B30),
        c_8_0: Color(0xFF000000),
        c_8_1: Color(0xFF27292B),
        c_8_2: Color(0xFF858C96),
        c_8_3: Color(0xFFABB1B8),
        c_8_4: Color(0xFFDADEE2),
        c_8_5: Color(0xFFF1F2F5),
        c_8_6: Color(0xFFF8F8F8),
        c_8_7: Color(0xFFFFFFFF),
        c_9_0: Color(0x242E6DFF),
        c_9_1: Color(0x24FF6300),
        shadow: Shadow(
          color: Color(0x1F27292B),
          offset: Offset(0, 4),
          blurRadius: 16,
        ),
      );

  /// 暗色
  factory WBColorSchemeData.dark() => const WBColorSchemeData._(
        c_0_0: Color(0xE6000000),
        c_0_1: Color(0xCC000000),
        c_0_2: Color(0xB3000000),
        c_0_3: Color(0x99000000),
        c_0_4: Color(0x80000000),
        c_0_5: Color(0x66000000),
        c_1_0: Color(0xFF2E6DFF),
        c_2_0: Color(0xFF5ABDFF),
        c_2_1: Color(0xFFFF6300),
        c_3_0: Color(0xFFFF3B30),
        c_8_0: Color(0xFF000000),
        c_8_1: Color(0xFF27292B),
        c_8_2: Color(0xFF858C96),
        c_8_3: Color(0xFFABB1B8),
        c_8_4: Color(0xFFDADEE2),
        c_8_5: Color(0xFFF1F2F5),
        c_8_6: Color(0xFFF8F8F8),
        c_8_7: Color(0xFFFFFFFF),
        c_9_0: Color(0x242E6DFF),
        c_9_1: Color(0x24FF6300),
        shadow: Shadow(
          color: Color(0x1F27292B),
          offset: Offset(0, 4),
          blurRadius: 16,
        ),
      );

  const WBColorSchemeData._({
    required this.c_0_0,
    required this.c_0_1,
    required this.c_0_2,
    required this.c_0_3,
    required this.c_0_4,
    required this.c_0_5,
    required this.c_1_0,
    required this.c_2_0,
    required this.c_2_1,
    required this.c_3_0,
    required this.c_8_0,
    required this.c_8_1,
    required this.c_8_2,
    required this.c_8_3,
    required this.c_8_4,
    required this.c_8_5,
    required this.c_8_6,
    required this.c_8_7,
    required this.c_9_0,
    required this.c_9_1,
    required this.shadow,
  });

  /// 灰度特殊颜色
  final Color c_0_0;

  /// 灰度特殊颜色
  final Color c_0_1;

  /// 灰度特殊颜色
  final Color c_0_2;

  /// 灰度特殊颜色
  final Color c_0_3;

  /// 灰度特殊颜色
  final Color c_0_4;

  /// 灰度特殊颜色
  final Color c_0_5;

  /// 主题色
  final Color c_1_0;

  /// 主题辅助色
  final Color c_2_0;

  /// 辅助色
  final Color c_2_1;

  /// 强烈警告:不可挽回的后果
  /// 价格
  /// 徽标(Badge):状态提醒
  /// 关键信息展示
  final Color c_3_0;

  /// 文字色，指主文字1
  final Color c_8_0;

  /// 文字色，指主文字1
  final Color c_8_1;

  /// 文字色，指主文字2、说明文字1
  final Color c_8_2;

  /// 文字色，指主文字2、说明文字1
  final Color c_8_3;

  /// 文字色，指 disable、提示文字等
  final Color c_8_4;

  /// 线条
  final Color c_8_5;

  /// 背景色
  final Color c_8_6;

  /// 白色
  final Color c_8_7;

  /// 特殊颜色
  /// 活动类型标签
  final Color c_9_0;

  /// 特殊颜色
  /// 活动类型标签
  final Color c_9_1;

  /// 投影
  final Shadow shadow;

  /// Color(0xE6000000) 黑色 透明度 90%
  Color get color_black_90 => c_0_0;

  /// Color(0xCC000000)
  Color get color_black_80 => c_0_1;

  /// Color(0xB3000000)
  Color get color_black_70 => c_0_2;

  /// Color(0x99000000)
  Color get color_black_60 => c_0_3;

  /// Color(0x80000000)
  Color get color_black_50 => c_0_4;

  /// Color(0x66000000)
  Color get color_black_40 => c_0_5;

  /// Color(0xFF2E6DFF)
  Color get color_2e6dff => c_1_0;

  /// Color(0xFF2E6DFF)
  Color get color_primary => c_1_0;

  /// Color(0xFF5ABDFF)
  Color get color_5abdff => c_2_0;

  /// Color(0xFF5ABDFF)
  Color get color_primary2 => c_2_0;

  /// Color(0xFFFF6300)
  Color get color_ff6300 => c_2_1;

  /// Color(0xFFFF6300)
  Color get color_orange => c_2_1;

  /// Color(0xFFFF3B30)
  Color get color_ff3b30 => c_3_0;

  /// Color(0xFFFF3B30)
  Color get color_red => c_3_0;

  /// Color(0xFF000000)
  Color get color_000000 => c_8_0;

  /// Color(0xFF000000)
  Color get color_black => c_8_0;

  /// Color(0xFF27292B)
  Color get color_27292b => c_8_1;

  /// Color(0xFF27292B)
  Color get color_grey1 => c_8_1;

  /// Color(0xFF858C96)
  Color get color_858c96 => c_8_2;

  /// Color(0xFF858C96)
  Color get color_grey2 => c_8_2;

  /// Color(0xFFABB1B8)
  Color get color_abb1b8 => c_8_3;

  /// Color(0xFF858C96)
  Color get color_grey3 => c_8_3;

  /// Color(0xFFDADEE2)
  Color get color_dadee2 => c_8_4;

  /// Color(0xFFDADEE2)
  Color get color_grey4 => c_8_4;

  /// Color(0xFFF1F2F5)
  Color get color_f1f2f5 => c_8_5;

  /// Color(0xFFDADEE2)
  Color get color_grey5 => c_8_5;

  /// Color(0xFFF8F8F8)
  Color get color_f8f8f8 => c_8_6;

  /// Color(0xFFF8F8F8)
  Color get color_grey6 => c_8_6;

  /// Color(0xFFF8F8F8)
  Color get color_bg => c_8_6;

  /// Color(0xFFFFFFFF)
  Color get color_ffffff => c_8_7;

  /// Color(0xFFFFFFFF)
  Color get color_grey7 => c_8_7;

  /// Color(0xFFFFFFFF)
  Color get color_white => c_8_7;

  /// Color(0x242E6DFF) 透明度 14%
  Color get color_2e6dff_14 => c_9_0;

  /// Color(0x242E6DFF) 透明度 14%
  Color get color_primary_14 => c_9_0;

  /// Color(0x24FF6300) 透明度 14%
  Color get color_ff6300_14 => c_9_1;

  /// Color(0x24FF6300) 透明度 14%
  Color get color_orange_14 => c_9_1;

  /// 拷贝
  WBColorSchemeData copyWith({
    Color? c_0_0,
    Color? c_0_1,
    Color? c_0_2,
    Color? c_0_3,
    Color? c_0_4,
    Color? c_0_5,
    Color? c_1_0,
    Color? c_2_0,
    Color? c_2_1,
    Color? c_3_0,
    Color? c_8_0,
    Color? c_8_1,
    Color? c_8_2,
    Color? c_8_3,
    Color? c_8_4,
    Color? c_8_5,
    Color? c_8_6,
    Color? c_8_7,
    Color? c_9_0,
    Color? c_9_1,
    Shadow? shadow,
  }) {
    return WBColorSchemeData(
      c_0_0: c_0_0 ?? this.c_0_0,
      c_0_1: c_0_1 ?? this.c_0_1,
      c_0_2: c_0_2 ?? this.c_0_2,
      c_0_3: c_0_3 ?? this.c_0_3,
      c_0_4: c_0_4 ?? this.c_0_4,
      c_0_5: c_0_5 ?? this.c_0_5,
      c_1_0: c_1_0 ?? this.c_1_0,
      c_2_0: c_2_0 ?? this.c_2_0,
      c_2_1: c_2_1 ?? this.c_2_1,
      c_3_0: c_3_0 ?? this.c_3_0,
      c_8_0: c_8_0 ?? this.c_8_0,
      c_8_1: c_8_1 ?? this.c_8_1,
      c_8_2: c_8_2 ?? this.c_8_2,
      c_8_3: c_8_3 ?? this.c_8_3,
      c_8_4: c_8_4 ?? this.c_8_4,
      c_8_5: c_8_5 ?? this.c_8_5,
      c_8_6: c_8_6 ?? this.c_8_6,
      c_8_7: c_8_7 ?? this.c_8_7,
      c_9_0: c_9_0 ?? this.c_9_0,
      c_9_1: c_9_1 ?? this.c_9_1,
      shadow: shadow ?? this.shadow,
    );
  }

  /// 合并
  WBColorSchemeData merge(WBColorSchemeData? other) {
    return copyWith(
      c_0_0: other?.c_0_0,
      c_0_1: other?.c_0_1,
      c_0_2: other?.c_0_2,
      c_0_3: other?.c_0_3,
      c_0_4: other?.c_0_4,
      c_0_5: other?.c_0_5,
      c_1_0: other?.c_1_0,
      c_2_0: other?.c_2_0,
      c_2_1: other?.c_2_1,
      c_3_0: other?.c_3_0,
      c_8_0: other?.c_8_0,
      c_8_1: other?.c_8_1,
      c_8_2: other?.c_8_2,
      c_8_3: other?.c_8_3,
      c_8_4: other?.c_8_4,
      c_8_5: other?.c_8_5,
      c_8_6: other?.c_8_6,
      c_8_7: other?.c_8_7,
      c_9_0: other?.c_9_0,
      c_9_1: other?.c_9_1,
      shadow: other?.shadow,
    );
  }

  /// 线性插值
  static WBColorSchemeData lerp(
      WBColorSchemeData a, WBColorSchemeData b, double t) {
    return WBColorSchemeData(
      c_0_0: Color.lerp(a.c_0_0, b.c_0_0, t)!,
      c_0_1: Color.lerp(a.c_0_1, b.c_0_1, t)!,
      c_0_2: Color.lerp(a.c_0_2, b.c_0_2, t)!,
      c_0_3: Color.lerp(a.c_0_3, b.c_0_3, t)!,
      c_0_4: Color.lerp(a.c_0_4, b.c_0_4, t)!,
      c_0_5: Color.lerp(a.c_0_5, b.c_0_5, t)!,
      c_1_0: Color.lerp(a.c_1_0, b.c_1_0, t)!,
      c_2_0: Color.lerp(a.c_2_0, b.c_2_0, t)!,
      c_2_1: Color.lerp(a.c_2_1, b.c_2_1, t)!,
      c_3_0: Color.lerp(a.c_3_0, b.c_3_0, t)!,
      c_8_0: Color.lerp(a.c_8_0, b.c_8_0, t)!,
      c_8_1: Color.lerp(a.c_8_1, b.c_8_1, t)!,
      c_8_2: Color.lerp(a.c_8_2, b.c_8_2, t)!,
      c_8_3: Color.lerp(a.c_8_3, b.c_8_3, t)!,
      c_8_4: Color.lerp(a.c_8_4, b.c_8_4, t)!,
      c_8_5: Color.lerp(a.c_8_5, b.c_8_5, t)!,
      c_8_6: Color.lerp(a.c_8_6, b.c_8_6, t)!,
      c_8_7: Color.lerp(a.c_8_7, b.c_8_7, t)!,
      c_9_0: Color.lerp(a.c_9_0, b.c_9_0, t)!,
      c_9_1: Color.lerp(a.c_9_1, b.c_9_1, t)!,
      shadow: Shadow.lerp(a.shadow, b.shadow, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is WBColorSchemeData &&
        other.c_0_0 == c_0_0 &&
        other.c_0_1 == c_0_1 &&
        other.c_0_2 == c_0_2 &&
        other.c_0_3 == c_0_3 &&
        other.c_0_4 == c_0_4 &&
        other.c_0_5 == c_0_5 &&
        other.c_1_0 == c_1_0 &&
        other.c_2_0 == c_2_0 &&
        other.c_2_1 == c_2_1 &&
        other.c_3_0 == c_3_0 &&
        other.c_8_0 == c_8_0 &&
        other.c_8_1 == c_8_1 &&
        other.c_8_2 == c_8_2 &&
        other.c_8_3 == c_8_3 &&
        other.c_8_4 == c_8_4 &&
        other.c_8_5 == c_8_5 &&
        other.c_8_6 == c_8_6 &&
        other.c_8_7 == c_8_7 &&
        other.c_9_0 == c_9_0 &&
        other.c_9_1 == c_9_1 &&
        other.shadow == shadow;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      c_0_0,
      c_0_1,
      c_0_2,
      c_0_3,
      c_0_4,
      c_0_5,
      c_1_0,
      c_2_0,
      c_2_1,
      c_3_0,
      c_8_0,
      c_8_1,
      c_8_2,
      c_8_3,
      c_8_4,
      c_8_5,
      c_8_6,
      c_8_7,
      c_9_0,
      c_9_1,
      shadow,
    ];
    return hashList(values);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    final defaultTheme = WBColorSchemeData.light();
    properties
        .add(ColorProperty('c_0_0', c_0_0, defaultValue: defaultTheme.c_0_0));
    properties
        .add(ColorProperty('c_0_1', c_0_1, defaultValue: defaultTheme.c_0_1));
    properties
        .add(ColorProperty('c_0_2', c_0_2, defaultValue: defaultTheme.c_0_2));
    properties
        .add(ColorProperty('c_0_3', c_0_3, defaultValue: defaultTheme.c_0_3));
    properties
        .add(ColorProperty('c_0_4', c_0_4, defaultValue: defaultTheme.c_0_4));
    properties
        .add(ColorProperty('c_0_5', c_0_5, defaultValue: defaultTheme.c_0_5));
    properties
        .add(ColorProperty('c_1_0', c_1_0, defaultValue: defaultTheme.c_1_0));
    properties
        .add(ColorProperty('c_1_0', c_1_0, defaultValue: defaultTheme.c_1_0));
    properties
        .add(ColorProperty('c_2_0', c_2_0, defaultValue: defaultTheme.c_2_0));
    properties
        .add(ColorProperty('c_2_1', c_2_1, defaultValue: defaultTheme.c_2_1));
    properties
        .add(ColorProperty('c_3_0', c_3_0, defaultValue: defaultTheme.c_3_0));
    properties
        .add(ColorProperty('c_8_0', c_8_0, defaultValue: defaultTheme.c_8_0));
    properties
        .add(ColorProperty('c_8_1', c_8_1, defaultValue: defaultTheme.c_8_1));
    properties
        .add(ColorProperty('c_8_2', c_8_2, defaultValue: defaultTheme.c_8_2));
    properties
        .add(ColorProperty('c_8_3', c_8_3, defaultValue: defaultTheme.c_8_3));
    properties
        .add(ColorProperty('c_8_4', c_8_4, defaultValue: defaultTheme.c_8_4));
    properties
        .add(ColorProperty('c_8_5', c_8_5, defaultValue: defaultTheme.c_8_5));
    properties
        .add(ColorProperty('c_8_6', c_8_6, defaultValue: defaultTheme.c_8_6));
    properties
        .add(ColorProperty('c_8_7', c_8_7, defaultValue: defaultTheme.c_8_7));
    properties
        .add(ColorProperty('c_9_0', c_9_0, defaultValue: defaultTheme.c_9_0));
    properties
        .add(ColorProperty('c_9_1', c_9_1, defaultValue: defaultTheme.c_9_1));
    // shadow
  }
}

/// 文本主题
class WBColorSchemeTheme extends InheritedTheme {
  /// 构造
  const WBColorSchemeTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    WBColorSchemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = WBColorSchemeTheme.of(context).merge(data);
        return WBColorSchemeTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题
  final WBColorSchemeData data;

  /// 上下文搜索
  static WBColorSchemeData of(BuildContext context) {
    final WBColorSchemeTheme? _data =
        context.dependOnInheritedWidgetOfExactType<WBColorSchemeTheme>();
    return _data?.data ?? WBTheme.of(context).colorScheme;
  }

  @override
  bool updateShouldNotify(WBColorSchemeTheme oldWidget) =>
      data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return WBColorSchemeTheme(data: data, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
