part of 'nav_bar.dart';

/// 导航栏主题数据
@immutable
class DSNavBarThemeData with Diagnosticable {
  /// 构造
  const DSNavBarThemeData({
    this.height,
    this.backgroundColor,

    /// 左侧
    this.leadingWidth,
    this.leadingIconPadding,
    this.leadingIconSize,
    this.leadingIconColor,

    /// 标题
    this.titleTextStyle,
  });

  /// 亮色
  const DSNavBarThemeData.light({
    this.height = 44.0,
    this.backgroundColor = const Color(0xFFFFFFFF),

    /// 左侧
    this.leadingWidth = 40,
    this.leadingIconPadding = const EdgeInsets.symmetric(
      vertical: 14,
      horizontal: 12,
    ),
    this.leadingIconSize = 16.0,
    this.leadingIconColor = wbTypographyLightColor,

    /// 标题
    /// [WBTypographyData] of [t18]
    /// [wbTypographyLightColor] + [FontWeight.w500]
    this.titleTextStyle = const TextStyle(
      debugLabel: 'DSNavBarThemeData.light titleTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: wbTypographyLightColor,
    ),
  });

  /// 暗色
  const DSNavBarThemeData.dark({
    this.height = 44.0,
    this.backgroundColor = const Color(0xFFFFFFFF),

    /// 左侧
    this.leadingWidth = 40,
    this.leadingIconPadding = const EdgeInsets.symmetric(
      vertical: 14,
      horizontal: 12,
    ),
    this.leadingIconSize = 16.0,
    this.leadingIconColor = wbTypographyDarkColor,

    /// 标题
    /// [WBTypographyData] of [t18]
    /// [wbTypographyDarkColor] + [FontWeight.w500]
    this.titleTextStyle = const TextStyle(
      debugLabel: 'DSNavBarThemeData.dark titleTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: wbTypographyDarkColor,
    ),
  });

  /// 高
  final double? height;

  /// 背景颜色
  final Color? backgroundColor;

  /// 左侧大小
  final double? leadingWidth;

  /// 左侧图标内边距
  final EdgeInsets? leadingIconPadding;

  /// 左侧图标大小
  final double? leadingIconSize;

  /// 左侧图标颜色
  final Color? leadingIconColor;

  /// 标题字体样式
  final TextStyle? titleTextStyle;

  /// 复制
  DSNavBarThemeData copyWith({
    double? height,
    Color? backgroundColor,
    double? leadingWidth,
    EdgeInsets? leadingIconPadding,
    double? leadingIconSize,
    Color? leadingIconColor,
    TextStyle? titleTextStyle,
  }) {
    return DSNavBarThemeData(
      height: height ?? this.height,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      leadingWidth: leadingWidth ?? this.leadingWidth,
      leadingIconPadding: leadingIconPadding ?? this.leadingIconPadding,
      leadingIconSize: leadingIconSize ?? this.leadingIconSize,
      leadingIconColor: leadingIconColor ?? this.leadingIconColor,
      titleTextStyle: titleTextStyle ?? this.titleTextStyle,
    );
  }

  /// 合并
  DSNavBarThemeData merge(DSNavBarThemeData? other) {
    return copyWith(
      height: other?.height,
      backgroundColor: other?.backgroundColor,
      leadingWidth: other?.leadingWidth,
      leadingIconPadding: other?.leadingIconPadding,
      leadingIconSize: other?.leadingIconSize,
      leadingIconColor: other?.leadingIconColor,
      titleTextStyle: other?.titleTextStyle,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSNavBarThemeData lerp(
      DSNavBarThemeData? a, DSNavBarThemeData? b, double t) {
    return DSNavBarThemeData(
      height: lerpDouble(a?.height, b?.height, t),
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      leadingWidth: lerpDouble(a?.leadingWidth, b?.leadingWidth, t),
      leadingIconPadding:
          EdgeInsets.lerp(a?.leadingIconPadding, b?.leadingIconPadding, t),
      leadingIconSize: lerpDouble(a?.leadingIconSize, b?.leadingIconSize, t),
      leadingIconColor: Color.lerp(a?.leadingIconColor, b?.leadingIconColor, t),
      titleTextStyle: TextStyle.lerp(a?.titleTextStyle, b?.titleTextStyle, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      height,
      backgroundColor,
      leadingWidth,
      leadingIconPadding,
      leadingIconSize,
      leadingIconColor,
      titleTextStyle,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSNavBarThemeData &&
        other.height == height &&
        other.backgroundColor == backgroundColor &&
        other.leadingWidth == leadingWidth &&
        other.leadingIconPadding == leadingIconPadding &&
        other.leadingIconSize == leadingIconSize &&
        other.leadingIconColor == leadingIconColor &&
        other.titleTextStyle == titleTextStyle;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
        .add(DiagnosticsProperty<double>('height', height, defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'backgroundColor', backgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('leadingWidth', leadingWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'leadingIconPadding', leadingIconPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'leadingIconSize', leadingIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'leadingIconColor', leadingIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'navBarTitleFontSize', titleTextStyle,
        defaultValue: null));
  }
}

/// 导航栏主题
class DSNavBarTheme extends InheritedTheme {
  /// 构造
  const DSNavBarTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSNavBarThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSNavBarTheme.of(context).merge(data);
        return DSNavBarTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSNavBarThemeData data;

  /// 上下文主题数据
  static DSNavBarThemeData of(BuildContext context) {
    final DSNavBarTheme? navBarTheme =
        context.dependOnInheritedWidgetOfExactType<DSNavBarTheme>();
    return navBarTheme?.data ?? DSTheme.of(context).navBarThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSNavBarTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSNavBarTheme oldWidget) => data != oldWidget.data;
}
