part of 'weclubbing_theme.dart';

/// 字体
const wbTypographyFontFamily = 'HarmonyOS_Sans_SC_Regular';

/// 包名
const wbTypographyFontPackage = 'weclubbing_theme';

/// 亮色
const wbTypographyLightColor = Color(0xFF27292B);

/// 暗色
const wbTypographyDarkColor = Color(0xFF27292B);

/// 文本主题数据
@immutable
class WBTypographyData with Diagnosticable {
  /// 构造
  const WBTypographyData({
    required TextStyle size1,
    required TextStyle size2,
    required TextStyle size3,
    required TextStyle size4,
    required TextStyle size5,
    required TextStyle size6,
    required TextStyle size7,
    required TextStyle size8,
    required TextStyle size9,
    required TextStyle size10,
    required TextStyle size11,
    required TextStyle size12,
  })  : _size1 = size1,
        _size2 = size2,
        _size3 = size3,
        _size4 = size4,
        _size5 = size5,
        _size6 = size6,
        _size7 = size7,
        _size8 = size8,
        _size9 = size9,
        _size10 = size10,
        _size11 = size11,
        _size12 = size12;

  /// 亮色
  const WBTypographyData.light()
      : _size1 = const TextStyle(
          debugLabel: 'size1',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 28,
          color: wbTypographyLightColor,
        ),
        _size2 = const TextStyle(
          debugLabel: 'size2',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 26,
          color: wbTypographyLightColor,
        ),
        _size3 = const TextStyle(
          debugLabel: 'size3',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 24,
          color: wbTypographyLightColor,
        ),
        _size4 = const TextStyle(
          debugLabel: 'size4',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 22,
          color: wbTypographyLightColor,
        ),
        _size5 = const TextStyle(
          debugLabel: 'size5',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 18,
          color: wbTypographyLightColor,
        ),
        _size6 = const TextStyle(
          debugLabel: 'size6',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 17,
          color: wbTypographyLightColor,
        ),
        _size7 = const TextStyle(
          debugLabel: 'size7',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 16,
          color: wbTypographyLightColor,
        ),
        _size8 = const TextStyle(
          debugLabel: 'size8',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 15,
          color: wbTypographyLightColor,
        ),
        _size9 = const TextStyle(
          debugLabel: 'size9',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 14,
          color: wbTypographyLightColor,
        ),
        _size10 = const TextStyle(
          debugLabel: 'size10',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 13,
          color: wbTypographyLightColor,
        ),
        _size11 = const TextStyle(
          debugLabel: 'size11',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 12,
          color: wbTypographyLightColor,
        ),
        _size12 = const TextStyle(
          debugLabel: 'size12',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 11,
          color: wbTypographyLightColor,
        );

  /// 暗色
  const WBTypographyData.dark()
      : _size1 = const TextStyle(
          debugLabel: 'size1',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 28,
          color: wbTypographyDarkColor,
        ),
        _size2 = const TextStyle(
          debugLabel: 'size2',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 26,
          color: wbTypographyDarkColor,
        ),
        _size3 = const TextStyle(
          debugLabel: 'size3',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 24,
          color: wbTypographyDarkColor,
        ),
        _size4 = const TextStyle(
          debugLabel: 'size4',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 22,
          color: wbTypographyDarkColor,
        ),
        _size5 = const TextStyle(
          debugLabel: 'size5',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 18,
          color: wbTypographyDarkColor,
        ),
        _size6 = const TextStyle(
          debugLabel: 'size6',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 17,
          color: wbTypographyDarkColor,
        ),
        _size7 = const TextStyle(
          debugLabel: 'size7',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 16,
          color: wbTypographyDarkColor,
        ),
        _size8 = const TextStyle(
          debugLabel: 'size8',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 15,
          color: wbTypographyDarkColor,
        ),
        _size9 = const TextStyle(
          debugLabel: 'size9',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 14,
          color: wbTypographyDarkColor,
        ),
        _size10 = const TextStyle(
          debugLabel: 'size10',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 13,
          color: wbTypographyDarkColor,
        ),
        _size11 = const TextStyle(
          debugLabel: 'size11',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 12,
          color: wbTypographyDarkColor,
        ),
        _size12 = const TextStyle(
          debugLabel: 'size12',
          package: wbTypographyFontPackage,
          fontFamily: wbTypographyFontFamily,
          fontSize: 11,
          color: wbTypographyDarkColor,
        );

  /// 模块标题1
  /// 商品价格、其他超大标题
  final TextStyle _size1;

  /// 模块标题2
  /// 标题切换文字
  final TextStyle _size2;

  /// 小模块标题1/正文1
  /// 标题切换文字、商品标题文字、列表文字、正文内容
  final TextStyle _size3;

  /// 小模块标题2/正文2
  /// 标题文字
  final TextStyle _size4;

  /// 辅助文字1
  /// 标题文字
  final TextStyle _size5;

  /// 辅助文字2
  /// 标题文字、正文内容
  final TextStyle _size6;

  /// 辅助文字3
  /// 标题文字、正文内容
  final TextStyle _size7;

  /// 辅助文字3
  /// 正文内容、协议
  final TextStyle _size8;

  /// 小模块标题2/正文2
  /// 信息较多且需要多呈现时的正文使用
  final TextStyle _size9;

  /// 辅助文字1
  /// 信息较多且需要多呈现时的正文使用、阅读文字
  final TextStyle _size10;

  /// 辅助文字2
  /// 注释文字、对主题进行释意的文字
  final TextStyle _size11;

  /// 辅助文字3
  /// 标签文字
  final TextStyle _size12;

  /// 28
  TextStyle get size1 => _size1.fw400.adaptTextStyle;

  /// 26
  TextStyle get size2 => _size2.fw400.adaptTextStyle;

  /// 24
  TextStyle get size3 => _size3.fw400.adaptTextStyle;

  /// 22
  TextStyle get size4 => _size4.fw400.adaptTextStyle;

  /// 18
  TextStyle get size5 => _size5.fw400.adaptTextStyle;

  /// 17
  TextStyle get size6 => _size6.fw400.adaptTextStyle;

  /// 16
  TextStyle get size7 => _size7.fw400.adaptTextStyle;

  /// 15
  TextStyle get size8 => _size8.fw400.adaptTextStyle;

  /// 14
  TextStyle get size9 => _size9.fw400.adaptTextStyle;

  /// 13
  TextStyle get size10 => _size10.fw400.adaptTextStyle;

  /// 12
  TextStyle get size11 => _size11.fw400.adaptTextStyle;

  /// 11
  TextStyle get size12 => _size12.fw400.adaptTextStyle;

  /// 28
  TextStyle get t28 => size1;

  /// 26
  TextStyle get t26 => size2;

  /// 24
  TextStyle get t24 => size3;

  /// 22
  TextStyle get t22 => size4;

  /// 18
  TextStyle get t18 => size5;

  /// 17
  TextStyle get t17 => size6;

  /// 16
  TextStyle get t16 => size7;

  /// 15
  TextStyle get t15 => size8;

  /// 14
  TextStyle get t14 => size9;

  /// 13
  TextStyle get t13 => size10;

  /// 12
  TextStyle get t12 => size11;

  /// 11
  TextStyle get t11 => size12;

  /// 拷贝
  WBTypographyData copyWith({
    TextStyle? size1,
    TextStyle? size2,
    TextStyle? size3,
    TextStyle? size4,
    TextStyle? size5,
    TextStyle? size6,
    TextStyle? size7,
    TextStyle? size8,
    TextStyle? size9,
    TextStyle? size10,
    TextStyle? size11,
    TextStyle? size12,
  }) =>
      WBTypographyData(
        size1: size1 ?? this.size1,
        size2: size2 ?? this.size2,
        size3: size3 ?? this.size3,
        size4: size4 ?? this.size4,
        size5: size5 ?? this.size5,
        size6: size6 ?? this.size6,
        size7: size7 ?? this.size7,
        size8: size8 ?? this.size8,
        size9: size9 ?? this.size9,
        size10: size10 ?? this.size10,
        size11: size11 ?? this.size11,
        size12: size12 ?? this.size12,
      );

  /// 合并
  WBTypographyData merge(WBTypographyData? other) {
    return copyWith(
      size1: other?.size1,
      size2: other?.size2,
      size3: other?.size3,
      size4: other?.size4,
      size5: other?.size5,
      size6: other?.size6,
      size7: other?.size7,
      size8: other?.size8,
      size9: other?.size9,
      size10: other?.size10,
      size11: other?.size11,
      size12: other?.size12,
    );
  }

  /// 线性插值
  static WBTypographyData lerp(
      WBTypographyData? a, WBTypographyData? b, double t) {
    return WBTypographyData(
      size1: TextStyle.lerp(a?.size1, b?.size1, t)!,
      size2: TextStyle.lerp(a?.size2, b?.size2, t)!,
      size3: TextStyle.lerp(a?.size3, b?.size3, t)!,
      size4: TextStyle.lerp(a?.size4, b?.size4, t)!,
      size5: TextStyle.lerp(a?.size5, b?.size5, t)!,
      size6: TextStyle.lerp(a?.size6, b?.size6, t)!,
      size7: TextStyle.lerp(a?.size7, b?.size7, t)!,
      size8: TextStyle.lerp(a?.size8, b?.size8, t)!,
      size9: TextStyle.lerp(a?.size9, b?.size9, t)!,
      size10: TextStyle.lerp(a?.size10, b?.size10, t)!,
      size11: TextStyle.lerp(a?.size11, b?.size11, t)!,
      size12: TextStyle.lerp(a?.size12, b?.size12, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is WBTypographyData &&
        size1 == other.size1 &&
        size2 == other.size2 &&
        size3 == other.size3 &&
        size4 == other.size4 &&
        size5 == other.size5 &&
        size6 == other.size6 &&
        size7 == other.size7 &&
        size8 == other.size8 &&
        size9 == other.size9 &&
        size10 == other.size10 &&
        size11 == other.size11 &&
        size12 == other.size12;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      size1,
      size2,
      size3,
      size4,
      size5,
      size6,
      size7,
      size8,
      size9,
      size10,
      size11,
      size12,
    ];
    return hashList(values);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    const defaultTheme = WBTypographyData.light();
    properties.add(DiagnosticsProperty<TextStyle>('size1', size1,
        defaultValue: defaultTheme.size1));
    properties.add(DiagnosticsProperty<TextStyle>('size2', size2,
        defaultValue: defaultTheme.size2));
    properties.add(DiagnosticsProperty<TextStyle>('size3', size3,
        defaultValue: defaultTheme.size3));
    properties.add(DiagnosticsProperty<TextStyle>('size4', size4,
        defaultValue: defaultTheme.size4));
    properties.add(DiagnosticsProperty<TextStyle>('size5', size5,
        defaultValue: defaultTheme.size5));
    properties.add(DiagnosticsProperty<TextStyle>('size6', size6,
        defaultValue: defaultTheme.size6));
    properties.add(DiagnosticsProperty<TextStyle>('size7', size7,
        defaultValue: defaultTheme.size7));
    properties.add(DiagnosticsProperty<TextStyle>('size8', size8,
        defaultValue: defaultTheme.size8));
    properties.add(DiagnosticsProperty<TextStyle>('size9', size9,
        defaultValue: defaultTheme.size9));
    properties.add(DiagnosticsProperty<TextStyle>('size10', size10,
        defaultValue: defaultTheme.size10));
    properties.add(DiagnosticsProperty<TextStyle>('size11', size11,
        defaultValue: defaultTheme.size11));
    properties.add(DiagnosticsProperty<TextStyle>('size12', size12,
        defaultValue: defaultTheme.size12));
  }
}

/// 文本主题
class WBTypographyTheme extends InheritedTheme {
  /// 构造
  const WBTypographyTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    WBTypographyData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = WBTypographyTheme.of(context).merge(data);
        return WBTypographyTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题
  final WBTypographyData data;

  /// 上下文搜索
  static WBTypographyData of(BuildContext context) {
    final WBTypographyTheme? _data =
        context.dependOnInheritedWidgetOfExactType<WBTypographyTheme>();
    return _data?.data ?? WBTheme.of(context).typography;
  }

  @override
  bool updateShouldNotify(WBTypographyTheme oldWidget) =>
      data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return WBTypographyTheme(data: data, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
