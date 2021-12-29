part of 'grid.dart';

/// 宫格主题数据
@immutable
class DSGridThemeData with Diagnosticable {
  /// 构造
  const DSGridThemeData({
    this.borderWidth,
    this.borderColor,
    this.itemHeight,
    this.itemContentSpacer,
    this.itemContentPadding,
    this.itemContentBackgroundColor,
    this.itemContentActiveColor,
    this.itemIconSize,
    this.itemTextStyle,
    this.scrollBarPadding,
    this.scrollBarMargin,
    this.scrollBarWidth,
    this.scrollBarHeight,
    this.scrollBarRadius,
    this.scrollBarColor,
    this.scrollBarIndicatorWidth,
    this.scrollBarIndicatorHeight,
    this.scrollBarIndicatorColor,
  });

  /// 亮色
  const DSGridThemeData.light({
    this.borderWidth = 0.5,
    this.borderColor = const Color(0xFFF1F2F5),
    this.itemHeight = 80,
    this.itemContentSpacer = 2,
    this.itemContentPadding = const EdgeInsets.all(13),
    this.itemContentBackgroundColor = const Color(0xFFFFFFFF),
    this.itemContentActiveColor = const Color(0xFFF1F2F5),
    this.itemIconSize = 32,
    this.itemTextStyle = const TextStyle(
      debugLabel: 'DSGridThemeData.light itemTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: wbTypographyLightColor,
    ),
    this.scrollBarPadding = EdgeInsets.zero,
    this.scrollBarMargin = const EdgeInsets.only(bottom: 4),
    this.scrollBarWidth = 40,
    this.scrollBarHeight = 4,
    this.scrollBarRadius = 4,
    this.scrollBarColor = const Color(0xFFF1F2F5),
    this.scrollBarIndicatorWidth = 20,
    this.scrollBarIndicatorHeight = 4,
    this.scrollBarIndicatorColor = const Color(0xFF2E6DFF),
  });

  /// 暗色
  const DSGridThemeData.dark({
    this.borderWidth = 0.5,
    this.borderColor = const Color(0xFFF1F2F5),
    this.itemHeight = 80,
    this.itemContentSpacer = 2,
    this.itemContentPadding = const EdgeInsets.all(13),
    this.itemContentBackgroundColor = const Color(0xFFFFFFFF),
    this.itemContentActiveColor = const Color(0xFFF1F2F5),
    this.itemIconSize = 32,
    this.itemTextStyle = const TextStyle(
      debugLabel: 'DSGridThemeData.dark itemTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: wbTypographyDarkColor,
    ),
    this.scrollBarPadding = EdgeInsets.zero,
    this.scrollBarMargin = const EdgeInsets.only(bottom: 4),
    this.scrollBarWidth = 40,
    this.scrollBarHeight = 4,
    this.scrollBarRadius = 4,
    this.scrollBarColor = const Color(0xFFF1F2F5),
    this.scrollBarIndicatorWidth = 20,
    this.scrollBarIndicatorHeight = 4,
    this.scrollBarIndicatorColor = const Color(0xFF2E6DFF),
  });

  /// 宫格边框宽度
  final double? borderWidth;

  /// 宫格边框颜色
  final Color? borderColor;

  /// 宫格 item 高
  final double? itemHeight;

  /// 宫格内容间距
  final double? itemContentSpacer;

  /// 宫格内边距
  final EdgeInsets? itemContentPadding;

  /// 宫格背景颜色
  final Color? itemContentBackgroundColor;

  /// 宫格高亮颜色
  final Color? itemContentActiveColor;

  /// 宫格图标大小
  final double? itemIconSize;

  /// 宫格字体样式
  final TextStyle? itemTextStyle;

  /// 滚动条内边距
  final EdgeInsets? scrollBarPadding;

  /// 滚动条外边距
  final EdgeInsets? scrollBarMargin;

  /// 滚动条宽度
  final double? scrollBarWidth;

  /// 滚动条高度
  final double? scrollBarHeight;

  /// 滚动条圆角
  final double? scrollBarRadius;

  /// 滚动条颜色
  final Color? scrollBarColor;

  /// 滚动条活动器宽度
  final double? scrollBarIndicatorWidth;

  /// 滚动条活动器高度
  final double? scrollBarIndicatorHeight;

  /// 滚动条活动器颜色
  final Color? scrollBarIndicatorColor;

  /// 复制
  DSGridThemeData copyWith({
    double? borderWidth,
    Color? borderColor,
    double? itemHeight,
    double? itemContentSpacer,
    EdgeInsets? itemContentPadding,
    Color? itemContentBackgroundColor,
    Color? itemContentActiveColor,
    double? itemIconSize,
    TextStyle? itemTextStyle,
    double? itemFontSize,
    EdgeInsets? scrollBarPadding,
    EdgeInsets? scrollBarMargin,
    double? scrollBarWidth,
    double? scrollBarHeight,
    double? scrollBarRadius,
    Color? scrollBarColor,
    double? scrollBarIndicatorWidth,
    double? scrollBarIndicatorHeight,
    Color? scrollBarIndicatorColor,
  }) {
    return DSGridThemeData(
      borderWidth: borderWidth ?? this.borderWidth,
      borderColor: borderColor ?? this.borderColor,
      itemHeight: itemHeight ?? this.itemHeight,
      itemContentSpacer: itemContentSpacer ?? this.itemContentSpacer,
      itemContentPadding: itemContentPadding ?? this.itemContentPadding,
      itemContentBackgroundColor:
          itemContentBackgroundColor ?? this.itemContentBackgroundColor,
      itemContentActiveColor:
          itemContentActiveColor ?? this.itemContentActiveColor,
      itemIconSize: itemIconSize ?? this.itemIconSize,
      itemTextStyle: itemTextStyle ?? this.itemTextStyle,
      scrollBarPadding: scrollBarPadding ?? this.scrollBarPadding,
      scrollBarMargin: scrollBarMargin ?? this.scrollBarMargin,
      scrollBarWidth: scrollBarWidth ?? this.scrollBarWidth,
      scrollBarHeight: scrollBarHeight ?? this.scrollBarHeight,
      scrollBarRadius: scrollBarRadius ?? this.scrollBarRadius,
      scrollBarColor: scrollBarColor ?? this.scrollBarColor,
      scrollBarIndicatorWidth:
          scrollBarIndicatorWidth ?? this.scrollBarIndicatorWidth,
      scrollBarIndicatorHeight:
          scrollBarIndicatorHeight ?? this.scrollBarIndicatorHeight,
      scrollBarIndicatorColor:
          scrollBarIndicatorColor ?? this.scrollBarIndicatorColor,
    );
  }

  /// 合并
  DSGridThemeData merge(DSGridThemeData? other) {
    return copyWith(
      borderWidth: other?.borderWidth,
      borderColor: other?.borderColor,
      itemHeight: other?.itemHeight,
      itemContentSpacer: other?.itemContentSpacer,
      itemContentPadding: other?.itemContentPadding,
      itemContentBackgroundColor: other?.itemContentBackgroundColor,
      itemContentActiveColor: other?.itemContentActiveColor,
      itemIconSize: other?.itemIconSize,
      itemTextStyle: other?.itemTextStyle,
      scrollBarPadding: other?.scrollBarPadding,
      scrollBarMargin: other?.scrollBarMargin,
      scrollBarWidth: other?.scrollBarWidth,
      scrollBarHeight: other?.scrollBarHeight,
      scrollBarRadius: other?.scrollBarRadius,
      scrollBarColor: other?.scrollBarColor,
      scrollBarIndicatorWidth: other?.scrollBarIndicatorWidth,
      scrollBarIndicatorHeight: other?.scrollBarIndicatorHeight,
      scrollBarIndicatorColor: other?.scrollBarIndicatorColor,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSGridThemeData lerp(
      DSGridThemeData? a, DSGridThemeData? b, double t) {
    return DSGridThemeData(
      borderWidth: lerpDouble(a?.borderWidth, b?.borderWidth, t),
      borderColor: Color.lerp(a?.borderColor, b?.borderColor, t),
      itemHeight: lerpDouble(a?.itemHeight, b?.itemHeight, t),
      itemContentSpacer:
          lerpDouble(a?.itemContentSpacer, b?.itemContentSpacer, t),
      itemContentPadding:
          EdgeInsets.lerp(a?.itemContentPadding, b?.itemContentPadding, t),
      itemContentBackgroundColor: Color.lerp(
          a?.itemContentBackgroundColor, b?.itemContentBackgroundColor, t),
      itemContentActiveColor:
          Color.lerp(a?.itemContentActiveColor, b?.itemContentActiveColor, t),
      itemIconSize: lerpDouble(a?.itemIconSize, b?.itemIconSize, t),
      itemTextStyle: TextStyle.lerp(a?.itemTextStyle, b?.itemTextStyle, t),
      scrollBarPadding:
          EdgeInsets.lerp(a?.scrollBarPadding, b?.scrollBarPadding, t),
      scrollBarMargin:
          EdgeInsets.lerp(a?.scrollBarMargin, b?.scrollBarMargin, t),
      scrollBarWidth: lerpDouble(a?.scrollBarWidth, b?.scrollBarWidth, t),
      scrollBarHeight: lerpDouble(a?.scrollBarHeight, b?.scrollBarHeight, t),
      scrollBarRadius: lerpDouble(a?.scrollBarRadius, b?.scrollBarRadius, t),
      scrollBarColor: Color.lerp(a?.scrollBarColor, b?.scrollBarColor, t),
      scrollBarIndicatorWidth:
          lerpDouble(a?.scrollBarIndicatorWidth, b?.scrollBarIndicatorWidth, t),
      scrollBarIndicatorHeight: lerpDouble(
          a?.scrollBarIndicatorHeight, b?.scrollBarIndicatorHeight, t),
      scrollBarIndicatorColor:
          Color.lerp(a?.scrollBarIndicatorColor, b?.scrollBarIndicatorColor, t),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is DSGridThemeData &&
        other.borderWidth == borderWidth &&
        other.borderColor == borderColor &&
        other.itemHeight == itemHeight &&
        other.itemContentSpacer == itemContentSpacer &&
        other.itemContentPadding == itemContentPadding &&
        other.itemContentBackgroundColor == itemContentBackgroundColor &&
        other.itemContentActiveColor == itemContentActiveColor &&
        other.itemIconSize == itemIconSize &&
        other.itemTextStyle == itemTextStyle &&
        other.scrollBarPadding == scrollBarPadding &&
        other.scrollBarMargin == scrollBarMargin &&
        other.scrollBarWidth == scrollBarWidth &&
        other.scrollBarHeight == scrollBarHeight &&
        other.scrollBarRadius == scrollBarRadius &&
        other.scrollBarColor == scrollBarColor &&
        other.scrollBarIndicatorWidth == scrollBarIndicatorWidth &&
        other.scrollBarIndicatorHeight == scrollBarIndicatorHeight &&
        other.scrollBarIndicatorColor == scrollBarIndicatorColor;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      borderWidth,
      borderColor,
      itemHeight,
      itemContentSpacer,
      itemContentPadding,
      itemContentBackgroundColor,
      itemContentActiveColor,
      itemIconSize,
      itemTextStyle,
      scrollBarPadding,
      scrollBarMargin,
      scrollBarWidth,
      scrollBarHeight,
      scrollBarRadius,
      scrollBarColor,
      scrollBarIndicatorWidth,
      scrollBarIndicatorHeight,
      scrollBarIndicatorColor,
    ];
    return hashList(values);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    const DSGridThemeData defaultTheme = DSGridThemeData.light();
    properties.add(DiagnosticsProperty<double>('borderWidth', borderWidth,
        defaultValue: defaultTheme.borderWidth));
    properties.add(DiagnosticsProperty<Color>('borderColor', borderColor,
        defaultValue: defaultTheme.borderColor));
    properties.add(DiagnosticsProperty<double>('itemHeight', itemHeight,
        defaultValue: defaultTheme.itemHeight));
    properties.add(DiagnosticsProperty<double>(
        'itemContentSpacer', itemContentSpacer,
        defaultValue: defaultTheme.itemContentSpacer));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'itemContentPadding', itemContentPadding,
        defaultValue: defaultTheme.itemContentPadding));
    properties.add(DiagnosticsProperty<Color>(
        'itemContentBackgroundColor', itemContentBackgroundColor,
        defaultValue: defaultTheme.itemContentBackgroundColor));
    properties.add(DiagnosticsProperty<Color>(
        'itemContentActiveColor', itemContentActiveColor,
        defaultValue: defaultTheme.itemContentActiveColor));
    properties.add(DiagnosticsProperty<double>('itemIconSize', itemIconSize,
        defaultValue: defaultTheme.itemIconSize));
    properties.add(DiagnosticsProperty<TextStyle>(
        'itemTextStyle', itemTextStyle,
        defaultValue: defaultTheme.itemTextStyle));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'scrollBarPadding', scrollBarPadding,
        defaultValue: defaultTheme.scrollBarPadding));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'scrollBarMargin', scrollBarMargin,
        defaultValue: defaultTheme.scrollBarMargin));
    properties.add(DiagnosticsProperty<double>('scrollBarWidth', scrollBarWidth,
        defaultValue: defaultTheme.scrollBarWidth));
    properties.add(DiagnosticsProperty<double>(
        'scrollBarHeight', scrollBarHeight,
        defaultValue: defaultTheme.scrollBarHeight));
    properties.add(DiagnosticsProperty<double>(
        'scrollBarRadius', scrollBarRadius,
        defaultValue: defaultTheme.scrollBarRadius));
    properties.add(DiagnosticsProperty<Color>('scrollBarColor', scrollBarColor,
        defaultValue: defaultTheme.scrollBarColor));
    properties.add(DiagnosticsProperty<double>(
        'scrollBarIndicatorWidth', scrollBarIndicatorWidth,
        defaultValue: defaultTheme.scrollBarIndicatorWidth));
    properties.add(DiagnosticsProperty<double>(
        'scrollBarIndicatorHeight', scrollBarIndicatorHeight,
        defaultValue: defaultTheme.scrollBarIndicatorHeight));
    properties.add(DiagnosticsProperty<Color>(
        'scrollBarIndicatorColor', scrollBarIndicatorColor,
        defaultValue: defaultTheme.scrollBarIndicatorColor));
  }
}

/// 文本主题
class DSGridTheme extends InheritedTheme {
  /// 构造
  const DSGridTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSGridThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSGridTheme.of(context).merge(data);
        return DSGridTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题
  final DSGridThemeData data;

  /// 上下文搜索
  static DSGridThemeData of(BuildContext context) {
    final DSGridTheme? gridTheme =
        context.dependOnInheritedWidgetOfExactType<DSGridTheme>();
    return gridTheme?.data ?? DSTheme.of(context).gridThemeData;
  }

  @override
  bool updateShouldNotify(DSGridTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSGridTheme(data: data, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
