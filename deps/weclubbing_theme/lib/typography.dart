part of 'weclubbing_theme.dart';

/// 字体
const wbFontFamily = 'HarmonyOS_Sans_SC_Regular';

/// 包名
const wbFontPackage = 'weclubbing_theme';

/// 文本主题数据
@immutable
class WBTypographyData with Diagnosticable {
  /// 构造
  factory WBTypographyData({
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
  }) =>
      WBTypographyData.light();

  /// 亮色
  factory WBTypographyData.light() => WBTypographyData.apply(
        color: const Color(0xFF27292B),
      );

  /// 暗色
  factory WBTypographyData.dark() => WBTypographyData.apply(
        color: const Color(0xFF27292B),
      );

  /// 自定义
  factory WBTypographyData.apply({
    String? fontFamily = wbFontFamily,
    String? fontPackage = wbFontPackage,
    double fontSizeFactor = 1.0,
    double fontSizeDelta = 0.0,
    Color? color,
    TextDecoration? decoration,
    Color? decorationColor,
    TextDecorationStyle? decorationStyle,
    bool enableAdapter = true,
  }) {
    return WBTypographyData._(
      size1: TextStyle(
        debugLabel: 'size1',
        fontFamily: fontFamily,
        fontSize: 28.adaptFontSize,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        color: color,
        package: fontPackage,
      ).apply(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      size2: TextStyle(
        debugLabel: 'size2',
        fontFamily: fontFamily,
        fontSize: 26.adaptFontSize,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        color: color,
        package: fontPackage,
      ).apply(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      size3: TextStyle(
        debugLabel: 'size3',
        fontFamily: fontFamily,
        fontSize: 24.adaptFontSize,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        color: color,
        package: fontPackage,
      ).apply(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      size4: TextStyle(
        debugLabel: 'size4',
        fontFamily: fontFamily,
        fontSize: 22.adaptFontSize,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        color: color,
        package: fontPackage,
      ).apply(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      size5: TextStyle(
        debugLabel: 'size5',
        fontFamily: fontFamily,
        fontSize: 18.adaptFontSize,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        color: color,
        package: fontPackage,
      ).apply(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      size6: TextStyle(
        debugLabel: 'size6',
        fontFamily: fontFamily,
        fontSize: 17.adaptFontSize,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        color: color,
        package: fontPackage,
      ).apply(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      size7: TextStyle(
        debugLabel: 'size7',
        fontFamily: fontFamily,
        fontSize: 16.adaptFontSize,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        color: color,
        package: fontPackage,
      ).apply(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      size8: TextStyle(
        debugLabel: 'size8',
        fontFamily: fontFamily,
        fontSize: 15.adaptFontSize,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        color: color,
        package: fontPackage,
      ).apply(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      size9: TextStyle(
        debugLabel: 'size9',
        fontFamily: fontFamily,
        fontSize: 14.adaptFontSize,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        color: color,
        package: fontPackage,
      ).apply(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      size10: TextStyle(
        debugLabel: 'size10',
        fontFamily: fontFamily,
        fontSize: 13.adaptFontSize,
        fontWeight: FontWeight.w400,
        color: color,
        package: fontPackage,
      ).apply(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      size11: TextStyle(
        debugLabel: 'size11',
        fontFamily: fontFamily,
        fontSize: 12.adaptFontSize,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        color: color,
        package: fontPackage,
      ).apply(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
      size12: TextStyle(
        debugLabel: 'size12',
        fontFamily: fontFamily,
        fontSize: 11.adaptFontSize,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        color: color,
        package: fontPackage,
      ).apply(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        fontSizeFactor: fontSizeFactor,
        fontSizeDelta: fontSizeDelta,
      ),
    );
  }

  const WBTypographyData._({
    required this.size1,
    required this.size2,
    required this.size3,
    required this.size4,
    required this.size5,
    required this.size6,
    required this.size7,
    required this.size8,
    required this.size9,
    required this.size10,
    required this.size11,
    required this.size12,
  });

  /// 模块标题1
  /// 商品价格、其他超大标题
  final TextStyle size1;

  /// 模块标题2
  /// 标题切换文字
  final TextStyle size2;

  /// 小模块标题1/正文1
  /// 标题切换文字、商品标题文字、列表文字、正文内容
  final TextStyle size3;

  /// 小模块标题2/正文2
  /// 标题文字
  final TextStyle size4;

  /// 辅助文字1
  /// 标题文字
  final TextStyle size5;

  /// 辅助文字2
  /// 标题文字、正文内容
  final TextStyle size6;

  /// 辅助文字3
  /// 标题文字、正文内容
  final TextStyle size7;

  /// 辅助文字3
  /// 正文内容、协议
  final TextStyle size8;

  /// 小模块标题2/正文2
  /// 信息较多且需要多呈现时的正文使用
  final TextStyle size9;

  /// 辅助文字1
  /// 信息较多且需要多呈现时的正文使用、阅读文字
  final TextStyle size10;

  /// 辅助文字2
  /// 注释文字、对主题进行释意的文字
  final TextStyle size11;

  /// 辅助文字3
  /// 标签文字
  final TextStyle size12;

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
    final defaultTheme = WBTypographyData.light();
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
