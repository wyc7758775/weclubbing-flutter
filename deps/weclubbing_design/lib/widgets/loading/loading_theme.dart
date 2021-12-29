part of 'loading.dart';

/// 加载主题数据
@immutable
class DSLoadingThemeData with Diagnosticable {
  /// 构造
  const DSLoadingThemeData({
    this.color,
    this.size,
    this.padding,
    this.circularBackgroundColor,
    this.textStyle,
  });

  /// 亮色
  const DSLoadingThemeData.light({
    this.color = const Color(0xFF2E6DFF),
    this.size = 30,
    this.padding = const EdgeInsets.only(left: 30),
    this.circularBackgroundColor = const Color(0xFFF8F8F8),
    this.textStyle = const TextStyle(
      debugLabel: 'DSPickerThemeData.light textStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Color(0xFF2E6DFF),
    ),
  });

  /// 暗色
  const DSLoadingThemeData.dark({
    this.color = const Color(0xFF2E6DFF),
    this.size = 30,
    this.padding = const EdgeInsets.only(left: 30),
    this.circularBackgroundColor = const Color(0xFFF8F8F8),
    this.textStyle = const TextStyle(
      debugLabel: 'DSPickerThemeData.dark textStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Color(0xFF2E6DFF),
    ),
  });

  /// 加载颜色
  final Color? color;

  /// 加载大小
  final double? size;

  /// 加载与文字的间距
  final EdgeInsets? padding;

  /// 转圈圈背景颜色
  final Color? circularBackgroundColor;

  /// 加载文字样式
  final TextStyle? textStyle;

  /// 复制
  DSLoadingThemeData copyWith({
    Color? color,
    double? size,
    EdgeInsets? padding,
    Color? circularBackgroundColor,
    TextStyle? textStyle,
  }) {
    return DSLoadingThemeData(
      color: color ?? this.color,
      size: size ?? this.size,
      padding: padding ?? this.padding,
      circularBackgroundColor:
          circularBackgroundColor ?? this.circularBackgroundColor,
      textStyle: textStyle ?? this.textStyle,
    );
  }

  /// 合并
  DSLoadingThemeData merge(DSLoadingThemeData? other) {
    return copyWith(
      color: other?.color,
      size: other?.size,
      padding: other?.padding,
      circularBackgroundColor: other?.circularBackgroundColor,
      textStyle: other?.textStyle,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSLoadingThemeData lerp(
      DSLoadingThemeData? a, DSLoadingThemeData? b, double t) {
    return DSLoadingThemeData(
      color: Color.lerp(a?.color, b?.color, t),
      size: lerpDouble(a?.size, b?.size, t),
      padding: EdgeInsets.lerp(a?.padding, b?.padding, t),
      circularBackgroundColor:
          Color.lerp(a?.circularBackgroundColor, b?.circularBackgroundColor, t),
      textStyle: TextStyle.lerp(a?.textStyle, b?.textStyle, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      color,
      size,
      padding,
      circularBackgroundColor,
      textStyle,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSLoadingThemeData &&
        other.color == color &&
        other.size == size &&
        other.padding == padding &&
        other.circularBackgroundColor == circularBackgroundColor &&
        other.textStyle == textStyle;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
        .add(DiagnosticsProperty<Color>('color', color, defaultValue: null));
    properties
        .add(DiagnosticsProperty<double>('size', size, defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>('padding', padding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'circularBackgroundColor', circularBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>('textStyle', textStyle,
        defaultValue: null));
  }
}

/// 按钮主题
class DSLoadingTheme extends InheritedTheme {
  /// 构造
  const DSLoadingTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSLoadingThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSLoadingTheme.of(context).merge(data);
        return DSLoadingTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSLoadingThemeData data;

  /// 上下文主题数据
  static DSLoadingThemeData of(BuildContext context) {
    final DSLoadingTheme? loadingTheme =
        context.dependOnInheritedWidgetOfExactType<DSLoadingTheme>();
    return loadingTheme?.data ?? DSTheme.of(context).loadingThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSLoadingTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSLoadingTheme oldWidget) => data != oldWidget.data;
}
