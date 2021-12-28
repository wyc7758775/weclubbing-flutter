part of 'divider.dart';

/// 分割线主题数据
@immutable
class DSDividerThemeData with Diagnosticable {
  /// 构造
  const DSDividerThemeData({
    this.margin,
    this.padding,
    this.textStyle,
    this.borderWidth,
    this.borderColor,
    this.contentPadding,
    this.contentLeftWidthRatio,
    this.contentRightWidthRatio,
  });

  /// 亮色
  const DSDividerThemeData.light({
    this.margin = EdgeInsets.zero,
    this.padding = EdgeInsets.zero,
    this.textStyle = const TextStyle(
      debugLabel: 'DSDividerThemeData.light textStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xFF858C96),
    ),
    this.borderWidth = 0.5,
    this.borderColor = const Color(0xFFF1F2F5),
    this.contentPadding = 16,
    this.contentLeftWidthRatio = 0.1,
    this.contentRightWidthRatio = 0.1,
  });

  /// 暗色
  const DSDividerThemeData.dark({
    this.margin = EdgeInsets.zero,
    this.padding = EdgeInsets.zero,
    this.textStyle = const TextStyle(
      debugLabel: 'DSDividerThemeData.dart textStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xFF858C96),
    ),
    this.borderWidth = 0.5,
    this.borderColor = const Color(0xFFF1F2F5),
    this.contentPadding = 16,
    this.contentLeftWidthRatio = 0.1,
    this.contentRightWidthRatio = 0.1,
  });

  /// 外边距
  final EdgeInsets? margin;

  /// 内边距
  final EdgeInsets? padding;

  /// 文本样式
  final TextStyle? textStyle;

  /// 边框宽度
  final double? borderWidth;

  /// 边框颜色
  final Color? borderColor;

  /// 文本内容内边距
  final double? contentPadding;

  /// 左分割线长度系数
  final double? contentLeftWidthRatio;

  /// 右分割线长度系数
  final double? contentRightWidthRatio;

  /// 拷贝
  DSDividerThemeData copyWith({
    EdgeInsets? margin,
    EdgeInsets? padding,
    TextStyle? textStyle,
    double? borderWidth,
    Color? borderColor,
    double? contentPadding,
    double? contentLeftWidthRatio,
    double? contentRightWidthRatio,
  }) {
    return DSDividerThemeData(
      margin: margin ?? this.margin,
      padding: padding ?? this.padding,
      textStyle: textStyle ?? this.textStyle,
      borderWidth: borderWidth ?? this.borderWidth,
      borderColor: borderColor ?? this.borderColor,
      contentPadding: contentPadding ?? this.contentPadding,
      contentLeftWidthRatio:
          contentLeftWidthRatio ?? this.contentLeftWidthRatio,
      contentRightWidthRatio:
          contentRightWidthRatio ?? this.contentRightWidthRatio,
    );
  }

  /// 合并
  DSDividerThemeData merge(DSDividerThemeData? other) {
    return copyWith(
      margin: other?.margin,
      padding: other?.padding,
      textStyle: other?.textStyle,
      borderWidth: other?.borderWidth,
      borderColor: other?.borderColor,
      contentPadding: other?.contentPadding,
      contentLeftWidthRatio: other?.contentLeftWidthRatio,
      contentRightWidthRatio: other?.contentRightWidthRatio,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSDividerThemeData lerp(
      DSDividerThemeData? a, DSDividerThemeData? b, double t) {
    return DSDividerThemeData(
      margin: EdgeInsets.lerp(a?.margin, b?.margin, t),
      padding: EdgeInsets.lerp(a?.padding, b?.padding, t),
      textStyle: TextStyle.lerp(a?.textStyle, b?.textStyle, t),
      borderWidth: lerpDouble(a?.borderWidth, b?.borderWidth, t),
      borderColor: Color.lerp(a?.borderColor, b?.borderColor, t),
      contentPadding: lerpDouble(a?.contentPadding, b?.contentPadding, t),
      contentLeftWidthRatio:
          lerpDouble(a?.contentLeftWidthRatio, b?.contentLeftWidthRatio, t),
      contentRightWidthRatio:
          lerpDouble(a?.contentRightWidthRatio, b?.contentRightWidthRatio, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      margin,
      padding,
      textStyle,
      borderWidth,
      borderColor,
      contentPadding,
      contentLeftWidthRatio,
      contentRightWidthRatio,
    ];

    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSDividerThemeData &&
        other.margin == margin &&
        other.padding == padding &&
        other.textStyle == textStyle &&
        other.borderWidth == borderWidth &&
        other.borderColor == borderColor &&
        other.contentPadding == contentPadding &&
        other.contentLeftWidthRatio == contentLeftWidthRatio &&
        other.contentRightWidthRatio == contentRightWidthRatio;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties.add(
        DiagnosticsProperty<EdgeInsets>('margin', margin, defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>('padding', padding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>('textStyle', textStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderWidth', borderWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('borderColor', borderColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('contentPadding', contentPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'contentLeftWidthRatio', contentLeftWidthRatio,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'contentRightWidthRatio', contentRightWidthRatio,
        defaultValue: null));
    super.debugFillProperties(properties);
  }
}

/// 分割线主题
class DSDividerTheme extends InheritedTheme {
  /// 构造
  const DSDividerTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSDividerThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSDividerTheme.of(context).merge(data);
        return DSDividerTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题
  final DSDividerThemeData data;

  /// 上下文搜索
  static DSDividerThemeData of(BuildContext context) {
    final DSDividerTheme? dividerTheme =
        context.dependOnInheritedWidgetOfExactType<DSDividerTheme>();
    return dividerTheme?.data ?? DSTheme.of(context).dividerThemeData;
  }

  @override
  bool updateShouldNotify(DSDividerTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSDividerTheme(data: data, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
