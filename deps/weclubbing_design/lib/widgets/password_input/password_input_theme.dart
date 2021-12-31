part of 'password_input.dart';

/// 设计规范-组件规范-密码输入框规范
@immutable
class DSPasswordInputThemeData with Diagnosticable {
  /// 构造
  DSPasswordInputThemeData({
    this.height,
    this.textStyle,
    this.borderWidth,
    this.borderColor,
    this.borderRadius,
    this.backgroundColor,
    this.cursorColor,
    this.cursorWidth,
    this.cursorHeight,
    this.cursorFadeInDuration,
    this.cursorFadeOutDuration,
    this.cursorFadeWaitForStarDuration,
  });

  /// 亮色
  const DSPasswordInputThemeData.light({
    this.height = 64.0,
    this.textStyle = const TextStyle(
      debugLabel: 'DSPasswordInputThemeData.light textStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: wbTypographyLightColor,
    ),
    this.borderWidth = 1.0,
    this.borderColor = const Color(0xFF000000),
    this.borderRadius = 8.0,
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.cursorColor = const Color(0xFF000000),
    this.cursorWidth = 2.0,
    this.cursorHeight = 16.0,
    this.cursorFadeInDuration = const Duration(milliseconds: 500),
    this.cursorFadeOutDuration = const Duration(milliseconds: 250),
    this.cursorFadeWaitForStarDuration = const Duration(milliseconds: 150),
  });

  /// 暗色
  const DSPasswordInputThemeData.dark({
    this.height = 64.0,
    this.textStyle = const TextStyle(
      debugLabel: 'DSPasswordInputThemeData.dark textStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: wbTypographyDarkColor,
    ),
    this.borderWidth = 1.0,
    this.borderColor = const Color(0xFF000000),
    this.borderRadius = 8.0,
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.cursorColor = const Color(0xFF000000),
    this.cursorWidth = 2.0,
    this.cursorHeight = 16.0,
    this.cursorFadeInDuration = const Duration(milliseconds: 500),
    this.cursorFadeOutDuration = const Duration(milliseconds: 250),
    this.cursorFadeWaitForStarDuration = const Duration(milliseconds: 150),
  });

  /// 高度
  final double? height;

  /// 文本样式
  final TextStyle? textStyle;

  /// 边框宽度
  final double? borderWidth;

  /// 边框颜色
  final Color? borderColor;

  /// 圆角
  final double? borderRadius;

  /// 背景颜色
  final Color? backgroundColor;

  /// 光标颜色
  final Color? cursorColor;

  /// 光标宽度
  final double? cursorWidth;

  /// 光标高度
  final double? cursorHeight;

  /// 光标渐入动画时间
  final Duration? cursorFadeInDuration;

  /// 光标渐出动画时间
  final Duration? cursorFadeOutDuration;

  /// 光标渐入渐出等待时间
  final Duration? cursorFadeWaitForStarDuration;

  /// 复制
  DSPasswordInputThemeData copyWith({
    double? height,
    double? gutter,
    TextStyle? textStyle,
    double? borderWidth,
    Color? borderColor,
    double? borderRadius,
    Color? backgroundColor,
    Color? cursorColor,
    double? cursorWidth,
    double? cursorHeight,
    Duration? cursorFadeInDuration,
    Duration? cursorFadeOutDuration,
    Duration? cursorFadeWaitForStarDuration,
  }) {
    return DSPasswordInputThemeData(
      height: height ?? this.height,
      textStyle: textStyle ?? this.textStyle,
      borderWidth: borderWidth ?? this.borderWidth,
      borderColor: borderColor ?? this.borderColor,
      borderRadius: borderRadius ?? this.borderRadius,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      cursorColor: cursorColor ?? this.cursorColor,
      cursorWidth: cursorWidth ?? this.cursorWidth,
      cursorHeight: cursorHeight ?? this.cursorHeight,
      cursorFadeInDuration: cursorFadeInDuration ?? this.cursorFadeInDuration,
      cursorFadeOutDuration:
          cursorFadeOutDuration ?? this.cursorFadeOutDuration,
      cursorFadeWaitForStarDuration:
          cursorFadeWaitForStarDuration ?? this.cursorFadeWaitForStarDuration,
    );
  }

  /// 合并
  DSPasswordInputThemeData merge(DSPasswordInputThemeData? other) {
    return copyWith(
      height: other?.height,
      textStyle: other?.textStyle,
      borderWidth: other?.borderWidth,
      borderColor: other?.borderColor,
      borderRadius: other?.borderRadius,
      backgroundColor: other?.backgroundColor,
      cursorColor: other?.cursorColor,
      cursorWidth: other?.cursorWidth,
      cursorHeight: other?.cursorHeight,
      cursorFadeInDuration: other?.cursorFadeInDuration,
      cursorFadeOutDuration: other?.cursorFadeOutDuration,
      cursorFadeWaitForStarDuration: other?.cursorFadeWaitForStarDuration,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSPasswordInputThemeData lerp(
      DSPasswordInputThemeData? a, DSPasswordInputThemeData? b, double t) {
    return DSPasswordInputThemeData(
      height: lerpDouble(a?.height, b?.height, t),
      textStyle: TextStyle.lerp(a?.textStyle, b?.textStyle, t),
      borderWidth: lerpDouble(a?.borderWidth, b?.borderWidth, t),
      borderColor: Color.lerp(a?.borderColor, b?.borderColor, t),
      borderRadius: lerpDouble(a?.borderRadius, b?.borderRadius, t),
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      cursorColor: Color.lerp(a?.cursorColor, b?.cursorColor, t),
      cursorWidth: lerpDouble(a?.cursorWidth, b?.cursorWidth, t),
      cursorHeight: lerpDouble(a?.cursorHeight, b?.cursorHeight, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      height,
      textStyle,
      borderWidth,
      borderColor,
      borderRadius,
      backgroundColor,
      cursorColor,
      cursorWidth,
      cursorHeight,
      cursorFadeInDuration,
      cursorFadeOutDuration,
      cursorFadeWaitForStarDuration,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSPasswordInputThemeData &&
        other.height == height &&
        other.textStyle == textStyle &&
        other.borderWidth == borderWidth &&
        other.borderColor == borderColor &&
        other.borderRadius == borderRadius &&
        other.backgroundColor == backgroundColor &&
        other.cursorColor == cursorColor &&
        other.cursorWidth == cursorWidth &&
        other.cursorHeight == cursorHeight &&
        other.cursorFadeInDuration == cursorFadeInDuration &&
        other.cursorFadeOutDuration == cursorFadeOutDuration &&
        other.cursorFadeWaitForStarDuration == cursorFadeWaitForStarDuration;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties
        .add(DiagnosticsProperty<double>('height', height, defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>('textStyle', textStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderWidth', borderWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('borderColor', borderColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderRadius', borderRadius,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'backgroundColor', backgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('cursorColor', cursorColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('cursorWidth', cursorWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('cursorHeight', cursorHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Duration>(
        'cursorFadeInDuration', cursorFadeInDuration,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Duration>(
        'cursorFadeOutDuration', cursorFadeOutDuration,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Duration>(
        'cursorFadeWaitForStarDuration', cursorFadeWaitForStarDuration,
        defaultValue: null));
  }
}

/// 导航栏主题
class DSPasswordInputTheme extends InheritedTheme {
  /// 构造
  const DSPasswordInputTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSPasswordInputThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSPasswordInputTheme.of(context).merge(data);
        return DSPasswordInputTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSPasswordInputThemeData data;

  /// 上下文主题数据
  static DSPasswordInputThemeData of(BuildContext context) {
    final DSPasswordInputTheme? passwordInpuTheme =
        context.dependOnInheritedWidgetOfExactType<DSPasswordInputTheme>();
    return passwordInpuTheme?.data ??
        DSTheme.of(context).passwordInputThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSPasswordInputTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSPasswordInputTheme oldWidget) =>
      data != oldWidget.data;
}
