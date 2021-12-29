part of 'image.dart';

/// 图片主题数据
@immutable
class DSImageThemeData with Diagnosticable {
  /// 构造
  const DSImageThemeData({
    this.placeholderBackgroundColor,
    this.loadingIconSize,
    this.loadingIconColor,
    this.errorIconSize,
    this.errorIconColor,
  });

  /// 亮色
  const DSImageThemeData.light({
    this.placeholderBackgroundColor = Colors.transparent,
    this.loadingIconSize = 32,
    this.loadingIconColor = const Color(0xFF858C96),
    this.errorIconSize = 32,
    this.errorIconColor = const Color(0xFF858C96),
  });

  /// 暗色
  const DSImageThemeData.dark({
    this.placeholderBackgroundColor = Colors.transparent,
    this.loadingIconSize = 32,
    this.loadingIconColor = const Color(0xFF858C96),
    this.errorIconSize = 32,
    this.errorIconColor = const Color(0xFF858C96),
  });

  /// 占位背景颜色
  final Color? placeholderBackgroundColor;

  /// 加载图片大小
  final double? loadingIconSize;

  /// 加载图片颜色
  final Color? loadingIconColor;

  /// 出错图片大小
  final double? errorIconSize;

  /// 加载图片颜色
  final Color? errorIconColor;

  /// 拷贝
  DSImageThemeData copyWith({
    Color? placeholderBackgroundColor,
    double? loadingIconSize,
    Color? loadingIconColor,
    double? errorIconSize,
    Color? errorIconColor,
  }) {
    return DSImageThemeData(
      placeholderBackgroundColor:
          placeholderBackgroundColor ?? this.placeholderBackgroundColor,
      loadingIconSize: loadingIconSize ?? this.loadingIconSize,
      loadingIconColor: loadingIconColor ?? this.loadingIconColor,
      errorIconSize: errorIconSize ?? this.errorIconSize,
      errorIconColor: errorIconColor ?? this.errorIconColor,
    );
  }

  /// 合并
  DSImageThemeData merge(DSImageThemeData? other) {
    return copyWith(
      placeholderBackgroundColor: other?.placeholderBackgroundColor,
      loadingIconSize: other?.loadingIconSize,
      loadingIconColor: other?.loadingIconColor,
      errorIconSize: other?.errorIconSize,
      errorIconColor: other?.errorIconColor,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSImageThemeData lerp(
      DSImageThemeData? a, DSImageThemeData? b, double t) {
    return DSImageThemeData(
      placeholderBackgroundColor: Color.lerp(
          a?.placeholderBackgroundColor, b?.placeholderBackgroundColor, t),
      loadingIconSize: lerpDouble(a?.loadingIconSize, b?.loadingIconSize, t),
      loadingIconColor: Color.lerp(a?.loadingIconColor, b?.loadingIconColor, t),
      errorIconSize: lerpDouble(a?.errorIconSize, b?.errorIconSize, t),
      errorIconColor: Color.lerp(a?.errorIconColor, b?.errorIconColor, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      placeholderBackgroundColor,
      loadingIconSize,
      loadingIconColor,
      errorIconSize,
      errorIconColor,
    ];

    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSImageThemeData &&
        other.placeholderBackgroundColor == placeholderBackgroundColor &&
        other.loadingIconSize == loadingIconSize &&
        other.loadingIconColor == loadingIconColor &&
        other.errorIconSize == errorIconSize &&
        other.errorIconColor == errorIconColor;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties.add(DiagnosticsProperty<Color>(
        'placeholderBackgroundColor', placeholderBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'loadingIconSize', loadingIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'loadingIconColor', loadingIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('errorIconSize', errorIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('errorIconColor', errorIconColor,
        defaultValue: null));
    super.debugFillProperties(properties);
  }
}

/// 分图片主题
class DSImageTheme extends InheritedTheme {
  /// 构造
  const DSImageTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSImageThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSImageTheme.of(context).merge(data);
        return DSImageTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题
  final DSImageThemeData data;

  /// 上下文搜索
  static DSImageThemeData of(BuildContext context) {
    final DSImageTheme? imageTheme =
        context.dependOnInheritedWidgetOfExactType<DSImageTheme>();
    return imageTheme?.data ?? DSTheme.of(context).imageThemeData;
  }

  @override
  bool updateShouldNotify(DSImageTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSImageTheme(data: data, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
