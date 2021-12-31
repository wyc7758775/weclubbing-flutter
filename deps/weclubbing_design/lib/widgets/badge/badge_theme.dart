part of 'badge.dart';

/// 徽标主题数据
@immutable
class DSBadgeThemeData with Diagnosticable {
  /// 构造
  const DSBadgeThemeData({
    this.size,
    this.textStyle,
    this.padding,
    this.borderRadius,
    this.borderWidth,
    this.borderColor,
    this.backgroundColor,
    this.badgeDotColor,
    this.dotSize,
  });

  /// 亮色
  const DSBadgeThemeData.light({
    this.size = 18,
    this.textStyle = const TextStyle(
      debugLabel: 'DSBadgeThemeData.light textStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 11,
      fontWeight: FontWeight.w500,
      color: Color(0xFFF1F2F5),
    ),
    this.padding = const EdgeInsets.symmetric(horizontal: 2),
    this.borderRadius = 999,
    this.borderWidth = 0,
    this.borderColor = Colors.transparent,
    this.backgroundColor = const Color(0xFFFF3B30),
    this.badgeDotColor = const Color(0xFFFF3B30),
    this.dotSize = 6,
  });

  /// 暗色
  const DSBadgeThemeData.dark({
    this.size = 18,
    this.textStyle = const TextStyle(
      debugLabel: 'DSBadgeThemeData.dark textStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 11,
      fontWeight: FontWeight.w500,
      color: Color(0xFFF1F2F5),
    ),
    this.padding = const EdgeInsets.symmetric(horizontal: 2),
    this.borderRadius = 999,
    this.borderWidth = 0,
    this.borderColor = Colors.transparent,
    this.backgroundColor = const Color(0xFFFF3B30),
    this.badgeDotColor = const Color(0xFFFF3B30),
    this.dotSize = 6,
  });

  /// 尺寸
  final double? size;

  /// 字体样式
  final TextStyle? textStyle;

  /// 内边距
  final EdgeInsets? padding;

  /// 边框圆角
  final double? borderRadius;

  /// 边框宽度
  final double? borderWidth;

  /// 边框颜色
  final Color? borderColor;

  /// 背景颜色
  final Color? backgroundColor;

  /// 点颜色
  final Color? badgeDotColor;

  /// 点尺寸
  final double? dotSize;

  /// 拷贝
  DSBadgeThemeData copyWith({
    double? size,
    TextStyle? textStyle,
    EdgeInsets? padding,
    double? badgeFontSize,
    double? borderRadius,
    double? borderWidth,
    Color? borderColor,
    Color? backgroundColor,
    Color? badgeDotColor,
    double? dotSize,
  }) {
    return DSBadgeThemeData(
      size: size ?? this.size,
      textStyle: textStyle ?? this.textStyle,
      padding: padding ?? this.padding,
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      borderColor: borderColor ?? this.borderColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      badgeDotColor: badgeDotColor ?? this.badgeDotColor,
      dotSize: dotSize ?? this.dotSize,
    );
  }

  /// 合并
  DSBadgeThemeData merge(DSBadgeThemeData? other) {
    return copyWith(
      size: other?.size,
      textStyle: other?.textStyle,
      padding: other?.padding,
      borderRadius: other?.borderRadius,
      borderWidth: other?.borderWidth,
      borderColor: other?.borderColor,
      backgroundColor: other?.backgroundColor,
      badgeDotColor: other?.badgeDotColor,
      dotSize: other?.dotSize,
    );
  }

  /// 线性插值
// ignore: prefer_constructors_over_static_methods
  static DSBadgeThemeData lerp(
      DSBadgeThemeData? a, DSBadgeThemeData? b, double t) {
    return DSBadgeThemeData(
      size: lerpDouble(a?.size, b?.size, t),
      textStyle: TextStyle.lerp(a?.textStyle, b?.textStyle, t),
      padding: EdgeInsets.lerp(a?.padding, b?.padding, t),
      borderRadius: lerpDouble(a?.borderRadius, b?.borderRadius, t),
      borderWidth: lerpDouble(a?.borderWidth, b?.borderWidth, t),
      borderColor: Color.lerp(a?.borderColor, b?.borderColor, t),
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      badgeDotColor: Color.lerp(a?.badgeDotColor, b?.badgeDotColor, t),
      dotSize: lerpDouble(a?.dotSize, b?.dotSize, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      size,
      textStyle,
      padding,
      borderRadius,
      borderWidth,
      borderColor,
      backgroundColor,
      badgeDotColor,
      dotSize,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is DSBadgeThemeData &&
        other.size == size &&
        other.textStyle == textStyle &&
        other.padding == padding &&
        other.borderRadius == borderRadius &&
        other.borderWidth == borderWidth &&
        other.borderColor == borderColor &&
        other.backgroundColor == backgroundColor &&
        other.badgeDotColor == badgeDotColor &&
        other.dotSize == dotSize;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
        .add(DiagnosticsProperty<double>('size', size, defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>('textStyle', textStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>('padding', padding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderRadius', borderRadius,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderWidth', borderWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('borderColor', borderColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'backgroundColor', backgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('badgeDotColor', badgeDotColor,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<double>('dotSize', dotSize, defaultValue: null));
    super.debugFillProperties(properties);
  }
}

/// 徽标主题
class DSBadgeTheme extends InheritedTheme {
  /// 构造
  const DSBadgeTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSBadgeThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        return DSBadgeTheme(
          key: key,
          data: DSBadgeTheme.of(context).merge(data),
          child: child,
        );
      },
    );
  }

  /// 主题数据
  final DSBadgeThemeData data;

  /// 上下文搜索
  static DSBadgeThemeData of(BuildContext context) {
    final DSBadgeTheme? badgeTheme =
        context.dependOnInheritedWidgetOfExactType<DSBadgeTheme>();
    return badgeTheme?.data ?? DSTheme.of(context).badgeThemeData;
  }

  @override
  bool updateShouldNotify(DSBadgeTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSBadgeTheme(data: data, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
