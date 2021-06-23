part of 'image.dart';

/// 图片主题数据
@immutable
class DSImageThemeData with Diagnosticable {
  /// 构造
  const DSImageThemeData({
    this.imagePlaceholderBackgroundColor,
    this.imageLoadingIconSize,
    this.imageLoadingIconColor,
    this.imageErrorIconSize,
    this.imageErrorIconColor,
  });

  /// 亮色
  const DSImageThemeData.light({
    this.imagePlaceholderBackgroundColor = Colors.transparent,
    this.imageLoadingIconSize = 32,
    this.imageLoadingIconColor = const Color(0xFFF8F8F8),
    this.imageErrorIconSize = 32,
    this.imageErrorIconColor = const Color(0xFFF8F8F8),
  });

  /// 暗色
  const DSImageThemeData.dark({
    this.imagePlaceholderBackgroundColor = Colors.transparent,
    this.imageLoadingIconSize = 32,
    this.imageLoadingIconColor = const Color(0xFFF8F8F8),
    this.imageErrorIconSize = 32,
    this.imageErrorIconColor = const Color(0xFFF8F8F8),
  });

  /// 占位背景颜色
  final Color? imagePlaceholderBackgroundColor;

  /// 加载图片大小
  final double? imageLoadingIconSize;

  /// 加载图片颜色
  final Color? imageLoadingIconColor;

  /// 出错图片大小
  final double? imageErrorIconSize;

  /// 加载图片颜色
  final Color? imageErrorIconColor;

  /// 拷贝
  DSImageThemeData copyWith({
    Color? imagePlaceholderBackgroundColor,
    double? imageLoadingIconSize,
    Color? imageLoadingIconColor,
    double? imageErrorIconSize,
    Color? imageErrorIconColor,
  }) {
    return DSImageThemeData(
      imagePlaceholderBackgroundColor: imagePlaceholderBackgroundColor ??
          this.imagePlaceholderBackgroundColor,
      imageLoadingIconSize: imageLoadingIconSize ?? this.imageLoadingIconSize,
      imageLoadingIconColor:
          imageLoadingIconColor ?? this.imageLoadingIconColor,
      imageErrorIconSize: imageErrorIconSize ?? this.imageErrorIconSize,
      imageErrorIconColor: imageErrorIconColor ?? this.imageErrorIconColor,
    );
  }

  /// 合并
  DSImageThemeData merge(DSImageThemeData? other) {
    return copyWith(
      imagePlaceholderBackgroundColor: other?.imagePlaceholderBackgroundColor,
      imageLoadingIconSize: other?.imageLoadingIconSize,
      imageLoadingIconColor: other?.imageLoadingIconColor,
      imageErrorIconSize: other?.imageErrorIconSize,
      imageErrorIconColor: other?.imageErrorIconColor,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSImageThemeData lerp(
      DSImageThemeData? a, DSImageThemeData? b, double t) {
    return DSImageThemeData(
      imagePlaceholderBackgroundColor: Color.lerp(
          a?.imagePlaceholderBackgroundColor,
          b?.imagePlaceholderBackgroundColor,
          t),
      imageLoadingIconSize:
          lerpDouble(a?.imageLoadingIconSize, b?.imageLoadingIconSize, t),
      imageLoadingIconColor:
          Color.lerp(a?.imageLoadingIconColor, b?.imageLoadingIconColor, t),
      imageErrorIconSize:
          lerpDouble(a?.imageErrorIconSize, b?.imageErrorIconSize, t),
      imageErrorIconColor:
          Color.lerp(a?.imageErrorIconColor, b?.imageErrorIconColor, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      imagePlaceholderBackgroundColor,
      imageLoadingIconSize,
      imageLoadingIconColor,
      imageErrorIconSize,
      imageErrorIconColor,
    ];

    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSImageThemeData &&
        other.imagePlaceholderBackgroundColor ==
            imagePlaceholderBackgroundColor &&
        other.imageLoadingIconSize == imageLoadingIconSize &&
        other.imageLoadingIconColor == imageLoadingIconColor &&
        other.imageErrorIconSize == imageErrorIconSize &&
        other.imageErrorIconColor == imageErrorIconColor;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties.add(DiagnosticsProperty<Color>(
        'imagePlaceholderBackgroundColor', imagePlaceholderBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'imageLoadingIconSize', imageLoadingIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'imageLoadingIconColor', imageLoadingIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'imageErrorIconSize', imageErrorIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'imageErrorIconColor', imageErrorIconColor,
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
