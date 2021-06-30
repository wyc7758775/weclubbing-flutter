part of 'loading.dart';

/// 加载主题数据
@immutable
class DSLoadingThemeData with Diagnosticable {
  /// 构造
  const DSLoadingThemeData({
    this.loadingTextColor,
    this.loadingTextFontSize,
    this.loadingColor,
    this.loadingSize,
    this.loadingSpacer,
    this.loadingCircularBackgroundColor,
  });

  /// 亮色
  const DSLoadingThemeData.light({
    this.loadingTextColor = const Color(0xFFF8F8F8),
    this.loadingTextFontSize = 16,
    this.loadingColor = const Color(0xFF2E6DFF),
    this.loadingSize = 30,
    this.loadingCircularBackgroundColor = const Color(0xFFF8F8F8),
    this.loadingSpacer = 10,
  });

  /// 暗色
  const DSLoadingThemeData.dark({
    this.loadingTextColor = const Color(0xFFF8F8F8),
    this.loadingTextFontSize = 16,
    this.loadingColor = const Color(0xFF2E6DFF),
    this.loadingSize = 30,
    this.loadingCircularBackgroundColor = const Color(0xFFF8F8F8),
    this.loadingSpacer = 10,
  });

  /// 加载文字颜色
  final Color? loadingTextColor;

  /// 加载文字大小
  final double? loadingTextFontSize;

  /// 加载颜色
  final Color? loadingColor;

  /// 加载大小
  final double? loadingSize;

  /// 转圈圈背景颜色
  final Color? loadingCircularBackgroundColor;

  /// 加载与文字的间距
  final double? loadingSpacer;

  /// 复制
  DSLoadingThemeData copyWith({
    Color? loadingTextColor,
    double? loadingTextFontSize,
    Color? loadingColor,
    double? loadingSize,
    Color? loadingCircularBackgroundColor,
    double? loadingSpacer,
  }) {
    return DSLoadingThemeData(
      loadingTextColor: loadingTextColor ?? this.loadingTextColor,
      loadingTextFontSize: loadingTextFontSize ?? this.loadingTextFontSize,
      loadingColor: loadingColor ?? this.loadingColor,
      loadingSize: loadingSize ?? this.loadingSize,
      loadingCircularBackgroundColor:
          loadingCircularBackgroundColor ?? this.loadingCircularBackgroundColor,
      loadingSpacer: loadingSpacer ?? this.loadingSpacer,
    );
  }

  /// 合并
  DSLoadingThemeData merge(DSLoadingThemeData? other) {
    return copyWith(
      loadingTextColor: other?.loadingTextColor,
      loadingTextFontSize: other?.loadingTextFontSize,
      loadingColor: other?.loadingColor,
      loadingSize: other?.loadingSize,
      loadingCircularBackgroundColor: other?.loadingCircularBackgroundColor,
      loadingSpacer: other?.loadingSpacer,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSLoadingThemeData lerp(
      DSLoadingThemeData? a, DSLoadingThemeData? b, double t) {
    return DSLoadingThemeData(
      loadingTextColor: Color.lerp(a?.loadingTextColor, b?.loadingTextColor, t),
      loadingTextFontSize:
          lerpDouble(a?.loadingTextFontSize, b?.loadingTextFontSize, t),
      loadingColor: Color.lerp(a?.loadingColor, b?.loadingColor, t),
      loadingSize: lerpDouble(a?.loadingSize, b?.loadingSize, t),
      loadingCircularBackgroundColor: Color.lerp(
          a?.loadingCircularBackgroundColor,
          b?.loadingCircularBackgroundColor,
          t),
      loadingSpacer: lerpDouble(a?.loadingSpacer, b?.loadingSpacer, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      loadingTextColor,
      loadingTextFontSize,
      loadingColor,
      loadingSize,
      loadingCircularBackgroundColor,
      loadingSpacer,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSLoadingThemeData &&
        other.loadingTextColor == loadingTextColor &&
        other.loadingTextFontSize == loadingTextFontSize &&
        other.loadingColor == loadingColor &&
        other.loadingSize == loadingSize &&
        other.loadingCircularBackgroundColor ==
            loadingCircularBackgroundColor &&
        other.loadingSpacer == loadingSpacer;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Color>(
        'loadingTextColor', loadingTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'loadingTextFontSize', loadingTextFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('loadingColor', loadingColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('loadingSize', loadingSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'loadingCircularBackgroundColor', loadingCircularBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('loadingSpacer', loadingSpacer,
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
