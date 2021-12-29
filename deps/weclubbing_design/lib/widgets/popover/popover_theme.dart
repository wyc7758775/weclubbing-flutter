part of 'popover.dart';

/// 气泡弹框主题
@immutable
class DSPopoverThemeData with Diagnosticable {
  ///
  DSPopoverThemeData({
    this.maxWidth,
    this.maxHeight,
    this.arrowWidth,
    this.arrowHeight,
    this.borderRadius,
    this.borderColor,
    this.borderWidth,
    this.backgroundColor,
    this.actionWidth,
    this.actionHeight,
    this.actionPadding,
    this.actionMargin,
    this.actionIconSize,
    this.actionIconColor,
    this.actionTextStyle,
    this.actionActiveColor,
  });

  /// 亮色
  const DSPopoverThemeData.light({
    this.maxWidth = 164,
    this.maxHeight = 248,
    this.arrowWidth = 12,
    this.arrowHeight = 6,
    this.borderRadius = 12,
    this.borderColor = const Color(0xFFF1F2F5),
    this.borderWidth = 0.5,
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.actionWidth = 164,
    this.actionHeight = 48,
    this.actionPadding =
        const EdgeInsets.symmetric(vertical: 14, horizontal: 36),
    this.actionIconSize = 20,
    this.actionIconColor = const Color(0xFF27292B),
    this.actionMargin = const EdgeInsets.only(right: 16),
    this.actionTextStyle = const TextStyle(
      debugLabel: 'DSPopoverThemeData.light actionTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: wbTypographyLightColor,
    ),
    this.actionActiveColor = const Color(0xFFF7F8FA),
  });

  /// 暗色
  const DSPopoverThemeData.dark({
    this.maxWidth = 164,
    this.maxHeight = 248,
    this.arrowWidth = 12,
    this.arrowHeight = 6,
    this.borderRadius = 12,
    this.borderColor = const Color(0xFFF1F2F5),
    this.borderWidth = 0.5,
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.actionWidth = 164,
    this.actionHeight = 48,
    this.actionPadding =
        const EdgeInsets.symmetric(vertical: 14, horizontal: 36),
    this.actionMargin = const EdgeInsets.only(right: 16),
    this.actionIconSize = 20,
    this.actionIconColor = const Color(0xFF27292B),
    this.actionTextStyle = const TextStyle(
      debugLabel: 'DSPopoverThemeData.dark actionTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: wbTypographyDarkColor,
    ),
    this.actionActiveColor = const Color(0xFFF7F8FA),
  });

  /// 最大宽度
  final double? maxWidth;

  /// 最大高度
  final double? maxHeight;

  /// 箭头宽度
  final double? arrowWidth;

  /// 箭头高度
  final double? arrowHeight;

  /// 圆角
  final double? borderRadius;

  /// 边框颜色
  final Color? borderColor;

  /// 边框宽度
  final double? borderWidth;

  /// 背景颜色
  final Color? backgroundColor;

  /// 选项宽度
  final double? actionWidth;

  /// 选项高度
  final double? actionHeight;

  /// 选项内边距
  final EdgeInsets? actionPadding;

  /// 选项图标外边距
  final EdgeInsets? actionMargin;

  /// 选项图标大小
  final double? actionIconSize;

  /// 选项图标颜色
  final Color? actionIconColor;

  /// 选项字体样式
  final TextStyle? actionTextStyle;

  /// 选项字体颜色
  final Color? actionActiveColor;

  /// 复制
  DSPopoverThemeData copyWith({
    double? maxWidth,
    double? maxHeight,
    double? arrowWidth,
    double? arrowHeight,
    double? borderRadius,
    Color? borderColor,
    double? borderWidth,
    Color? backgroundColor,
    double? actionWidth,
    double? actionHeight,
    EdgeInsets? actionPadding,
    EdgeInsets? actionMargin,
    double? actionIconSize,
    Color? actionIconColor,
    TextStyle? actionTextStyle,
    Color? actionActiveColor,
  }) {
    return DSPopoverThemeData(
      maxWidth: maxWidth ?? this.maxWidth,
      maxHeight: maxHeight ?? this.maxHeight,
      arrowWidth: arrowWidth ?? this.arrowWidth,
      arrowHeight: arrowHeight ?? this.arrowHeight,
      borderRadius: borderRadius ?? this.borderRadius,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      actionWidth: actionWidth ?? this.actionWidth,
      actionHeight: actionHeight ?? this.actionHeight,
      actionPadding: actionPadding ?? this.actionPadding,
      actionMargin: actionMargin ?? this.actionMargin,
      actionIconSize: actionIconSize ?? this.actionIconSize,
      actionIconColor: actionIconColor ?? this.actionIconColor,
      actionTextStyle: actionTextStyle ?? this.actionTextStyle,
      actionActiveColor: actionActiveColor ?? this.actionActiveColor,
    );
  }

  /// 合并
  DSPopoverThemeData merge(DSPopoverThemeData? other) {
    return copyWith(
      maxWidth: other?.maxWidth,
      maxHeight: other?.maxHeight,
      arrowWidth: other?.arrowWidth,
      arrowHeight: other?.arrowHeight,
      borderRadius: other?.borderRadius,
      borderColor: other?.borderColor,
      borderWidth: other?.borderWidth,
      backgroundColor: other?.backgroundColor,
      actionWidth: other?.actionWidth,
      actionHeight: other?.actionHeight,
      actionPadding: other?.actionPadding,
      actionMargin: other?.actionMargin,
      actionIconSize: other?.actionIconSize,
      actionIconColor: other?.actionIconColor,
      actionTextStyle: other?.actionTextStyle,
      actionActiveColor: other?.actionActiveColor,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSPopoverThemeData lerp(
      DSPopoverThemeData? a, DSPopoverThemeData? b, double t) {
    return DSPopoverThemeData(
      maxWidth: lerpDouble(a?.maxWidth, b?.maxWidth, t),
      maxHeight: lerpDouble(a?.maxHeight, b?.maxHeight, t),
      arrowWidth: lerpDouble(a?.arrowWidth, b?.arrowWidth, t),
      arrowHeight: lerpDouble(a?.arrowHeight, b?.arrowHeight, t),
      borderRadius: lerpDouble(a?.borderRadius, b?.borderRadius, t),
      borderColor: Color.lerp(a?.borderColor, b?.borderColor, t),
      borderWidth: lerpDouble(a?.borderWidth, b?.borderWidth, t),
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      actionWidth: lerpDouble(a?.actionWidth, b?.actionWidth, t),
      actionHeight: lerpDouble(a?.actionHeight, b?.actionHeight, t),
      actionPadding: EdgeInsets.lerp(a?.actionPadding, b?.actionPadding, t),
      actionMargin: EdgeInsets.lerp(a?.actionMargin, b?.actionMargin, t),
      actionIconSize: lerpDouble(a?.actionIconSize, b?.actionIconSize, t),
      actionIconColor: Color.lerp(a?.actionIconColor, b?.actionIconColor, t),
      actionTextStyle:
          TextStyle.lerp(a?.actionTextStyle, b?.actionTextStyle, t),
      actionActiveColor:
          Color.lerp(a?.actionActiveColor, b?.actionActiveColor, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      maxWidth,
      maxHeight,
      arrowWidth,
      arrowHeight,
      borderRadius,
      borderColor,
      borderWidth,
      backgroundColor,
      actionWidth,
      actionHeight,
      actionPadding,
      actionMargin,
      actionIconSize,
      actionIconColor,
      actionTextStyle,
      actionActiveColor,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSPopoverThemeData &&
        other.maxWidth == maxWidth &&
        other.maxHeight == maxHeight &&
        other.arrowWidth == arrowWidth &&
        other.arrowHeight == arrowHeight &&
        other.borderRadius == borderRadius &&
        other.borderColor == borderColor &&
        other.borderWidth == borderWidth &&
        other.backgroundColor == backgroundColor &&
        other.actionWidth == actionWidth &&
        other.actionHeight == actionHeight &&
        other.actionPadding == actionPadding &&
        other.actionMargin == actionMargin &&
        other.actionIconSize == actionIconSize &&
        other.actionIconColor == actionIconColor &&
        other.actionTextStyle == actionTextStyle &&
        other.actionActiveColor == actionActiveColor;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
        DiagnosticsProperty<double>('maxWidth', maxWidth, defaultValue: null));
    properties.add(DiagnosticsProperty<double>('maxHeight', maxHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('arrowWidth', arrowWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('arrowHeight', arrowHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderRadius', borderRadius,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('borderColor', borderColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderWidth', borderWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'backgroundColor', backgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('actionWidth', actionWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('actionHeight', actionHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'actionPadding', actionPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>('actionMargin', actionMargin,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('actionIconSize', actionIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'actionIconColor', actionIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'actionTextStyle', actionTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'actionActiveColor', actionActiveColor,
        defaultValue: null));
  }
}

/// 导航栏主题
class DSPopoverTheme extends InheritedTheme {
  /// 构造
  const DSPopoverTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSPopoverThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSPopoverTheme.of(context).merge(data);
        return DSPopoverTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSPopoverThemeData data;

  /// 上下文主题数据
  static DSPopoverThemeData of(BuildContext context) {
    final DSPopoverTheme? popoverTheme =
        context.dependOnInheritedWidgetOfExactType<DSPopoverTheme>();
    return popoverTheme?.data ?? DSTheme.of(context).popoverThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSPopoverTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSPopoverTheme oldWidget) => data != oldWidget.data;
}
