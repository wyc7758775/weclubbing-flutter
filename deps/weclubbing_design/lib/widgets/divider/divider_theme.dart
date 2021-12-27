part of 'divider.dart';

/// 分割线主题数据
@immutable
class DSDividerThemeData with Diagnosticable {
  /// 构造
  const DSDividerThemeData({
    this.margin,
    this.padding,
    this.textColor,
    this.fontSize,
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
    this.textColor = const Color(0xFF858C96),
    this.fontSize = 14,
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
    this.textColor = const Color(0xFF858C96),
    this.fontSize = 14,
    this.borderWidth = 0.5,
    this.borderColor = const Color(0xFFF1F2F5),
    this.contentPadding = 16,
    this.contentLeftWidthRatio = 0.1,
    this.contentRightWidthRatio = 0.1,
  });

  /// 外边距
  final EdgeInsetsGeometry? margin;

  /// 内边距
  final EdgeInsetsGeometry? padding;

  /// 文本颜色
  final Color? textColor;

  /// 文本大小
  final double? fontSize;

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
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
    Color? textColor,
    double? fontSize,
    double? borderWidth,
    Color? borderColor,
    double? contentPadding,
    double? contentLeftWidthRatio,
    double? contentRightWidthRatio,
  }) {
    return DSDividerThemeData(
      margin: margin ?? this.margin,
      padding: padding ?? this.padding,
      textColor: textColor ?? this.textColor,
      fontSize: fontSize ?? this.fontSize,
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
      textColor: other?.textColor,
      fontSize: other?.fontSize,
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
      margin: EdgeInsetsGeometry.lerp(a?.margin, b?.margin, t),
      padding: EdgeInsetsGeometry.lerp(a?.padding, b?.padding, t),
      textColor: Color.lerp(a?.textColor, b?.textColor, t),
      fontSize: lerpDouble(a?.fontSize, b?.fontSize, t),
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
      textColor,
      fontSize,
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
        other.textColor == textColor &&
        other.fontSize == fontSize &&
        other.borderWidth == borderWidth &&
        other.borderColor == borderColor &&
        other.contentPadding == contentPadding &&
        other.contentLeftWidthRatio == contentLeftWidthRatio &&
        other.contentRightWidthRatio == contentRightWidthRatio;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties.add(DiagnosticsProperty<EdgeInsetsGeometry>('margin', margin,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsetsGeometry>('padding', padding,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<Color>('textColor', textColor, defaultValue: null));
    properties.add(
        DiagnosticsProperty<double>('fontSize', fontSize, defaultValue: null));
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
