part of 'cell_group.dart';

/// 单元格组主题数据
@immutable
class DSCellGroupThemeData with Diagnosticable {
  /// 构造
  const DSCellGroupThemeData({
    this.backgroundColor,
    this.borderWidth,
    this.borderColor,
    this.titleTextStyle,
    this.titlePadding,
  });

  /// 亮色
  const DSCellGroupThemeData.light({
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.borderWidth = 0.5,
    this.borderColor = const Color(0xFFF1F2F5),
    this.titleTextStyle = const TextStyle(
      debugLabel: 'DSCellGroupThemeData.light titleTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: wbTypographyLightColor,
    ),
    this.titlePadding = const EdgeInsets.all(12),
  });

  /// 暗色
  const DSCellGroupThemeData.dark({
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.borderWidth = 0.5,
    this.borderColor = const Color(0xFFF1F2F5),
    this.titleTextStyle = const TextStyle(
      debugLabel: 'DSCellGroupThemeData.dark titleTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: wbTypographyDarkColor,
    ),
    this.titlePadding = const EdgeInsets.all(12),
  });

  /// 背景颜色
  final Color? backgroundColor;

  /// 边框宽度
  final double? borderWidth;

  /// 边框颜色
  final Color? borderColor;

  /// 标题字体样式
  final TextStyle? titleTextStyle;

  /// 标题纵向内边距
  final EdgeInsets? titlePadding;

  /// 复制
  DSCellGroupThemeData copyWith({
    Color? backgroundColor,
    double? borderWidth,
    Color? borderColor,
    TextStyle? titleTextStyle,
    EdgeInsets? titlePadding,
  }) {
    return DSCellGroupThemeData(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderColor: borderColor ?? this.borderColor,
      titleTextStyle: titleTextStyle ?? this.titleTextStyle,
      titlePadding: titlePadding ?? this.titlePadding,
    );
  }

  /// 合并
  DSCellGroupThemeData merge(DSCellGroupThemeData? other) {
    return copyWith(
      backgroundColor: other?.backgroundColor,
      borderWidth: other?.borderWidth,
      borderColor: other?.borderColor,
      titleTextStyle: other?.titleTextStyle,
      titlePadding: other?.titlePadding,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSCellGroupThemeData lerp(
      DSCellGroupThemeData? a, DSCellGroupThemeData? b, double t) {
    return DSCellGroupThemeData(
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      borderWidth: lerpDouble(a?.borderWidth, b?.borderWidth, t),
      borderColor: Color.lerp(a?.borderColor, b?.borderColor, t),
      titleTextStyle: TextStyle.lerp(a?.titleTextStyle, b?.titleTextStyle, t),
      titlePadding: EdgeInsets.lerp(a?.titlePadding, b?.titlePadding, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      backgroundColor,
      borderWidth,
      borderColor,
      titleTextStyle,
      titlePadding,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSCellGroupThemeData &&
        other.backgroundColor == backgroundColor &&
        other.borderWidth == borderWidth &&
        other.borderColor == borderColor &&
        other.titleTextStyle == titleTextStyle &&
        other.titlePadding == titlePadding;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Color>(
        'backgroundColor', backgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderWidth', borderWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('borderColor', borderColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'titleTextStyle', titleTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>('titlePadding', titlePadding,
        defaultValue: null));
  }
}

/// 单元格组主题
class DSCellGroupTheme extends InheritedTheme {
  /// 构造
  const DSCellGroupTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSCellGroupThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSCellGroupTheme.of(context).merge(data);
        return DSCellGroupTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSCellGroupThemeData data;

  /// 上下文主题数据
  static DSCellGroupThemeData of(BuildContext context) {
    final DSCellGroupTheme? cellGroupTheme =
        context.dependOnInheritedWidgetOfExactType<DSCellGroupTheme>();
    return cellGroupTheme?.data ?? DSTheme.of(context).cellGroupThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSCellGroupTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSCellGroupTheme oldWidget) => data != oldWidget.data;
}
