part of 'tabs.dart';

///
@immutable
class DSTabBarThemeData with Diagnosticable {
  ///
  const DSTabBarThemeData({
    this.indicator,
    this.indicatorColor,
    this.indicatorSize,
    this.labelColor,
    this.labelPadding,
    this.labelStyle,
    this.unselectedLabelColor,
    this.unselectedLabelStyle,
  });

  /// 亮色
  const DSTabBarThemeData.light({
    this.indicator,
    this.indicatorColor = const Color(0xFF2E6DFF),
    this.indicatorSize = TabBarIndicatorSize.tab,
    this.labelColor = const Color(0xFF2E6DFF),
    this.labelPadding = const EdgeInsets.symmetric(horizontal: 16.0),
    this.labelStyle = const TextStyle(
      debugLabel: 'DSTabBarThemeData.dart labelStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Color(0xFF2E6DFF),
    ),
    this.unselectedLabelColor = const Color(0xFF27292B),
    this.unselectedLabelStyle = const TextStyle(
      debugLabel: 'DSTabBarThemeData.dart unselectedLabelStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Color(0xFF27292B),
    ),
  });

  /// 暗色
  const DSTabBarThemeData.dark({
    this.indicator,
    this.indicatorColor = const Color(0xFF2E6DFF),
    this.indicatorSize = TabBarIndicatorSize.tab,
    this.labelColor = const Color(0xFF2E6DFF),
    this.labelPadding = const EdgeInsets.symmetric(horizontal: 16.0),
    this.labelStyle = const TextStyle(
      debugLabel: 'DSTabBarThemeData.dart labelStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Color(0xFF2E6DFF),
    ),
    this.unselectedLabelColor = const Color(0xFF27292B),
    this.unselectedLabelStyle = const TextStyle(
      debugLabel: 'DSTabBarThemeData.dart unselectedLabelStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Color(0xFF27292B),
    ),
  });

  ///
  final Decoration? indicator;

  ///
  final Color? indicatorColor;

  ///
  final TabBarIndicatorSize? indicatorSize;

  ///
  final Color? labelColor;

  ///
  final EdgeInsetsGeometry? labelPadding;

  ///
  final TextStyle? labelStyle;

  ///
  final Color? unselectedLabelColor;

  ///
  final TextStyle? unselectedLabelStyle;

  ///
  DSTabBarThemeData copyWith({
    Decoration? indicator,
    Color? indicatorColor,
    TabBarIndicatorSize? indicatorSize,
    Color? labelColor,
    EdgeInsetsGeometry? labelPadding,
    TextStyle? labelStyle,
    Color? unselectedLabelColor,
    TextStyle? unselectedLabelStyle,
  }) {
    return DSTabBarThemeData(
      indicator: indicator ?? this.indicator,
      indicatorColor: indicatorColor ?? this.indicatorColor,
      indicatorSize: indicatorSize ?? this.indicatorSize,
      labelColor: labelColor ?? this.labelColor,
      labelPadding: labelPadding ?? this.labelPadding,
      labelStyle: labelStyle ?? this.labelStyle,
      unselectedLabelColor: unselectedLabelColor ?? this.unselectedLabelColor,
      unselectedLabelStyle: unselectedLabelStyle ?? this.unselectedLabelStyle,
    );
  }

  /// 合并
  DSTabBarThemeData merge(DSTabBarThemeData? other) {
    return copyWith(
      indicator: other?.indicator,
      indicatorColor: other?.indicatorColor,
      indicatorSize: other?.indicatorSize,
      labelColor: other?.labelColor,
      labelPadding: other?.labelPadding,
      labelStyle: other?.labelStyle,
      unselectedLabelColor: other?.unselectedLabelColor,
      unselectedLabelStyle: other?.unselectedLabelStyle,
    );
  }

  ///
  static DSTabBarThemeData lerp(
      DSTabBarThemeData a, DSTabBarThemeData b, double t) {
    return DSTabBarThemeData(
      indicator: Decoration.lerp(a.indicator, b.indicator, t),
      indicatorColor: Color.lerp(a.indicatorColor, b.indicatorColor, t),
      indicatorSize: t < 0.5 ? a.indicatorSize : b.indicatorSize,
      labelColor: Color.lerp(a.labelColor, b.labelColor, t),
      labelPadding: EdgeInsetsGeometry.lerp(a.labelPadding, b.labelPadding, t),
      labelStyle: TextStyle.lerp(a.labelStyle, b.labelStyle, t),
      unselectedLabelColor:
          Color.lerp(a.unselectedLabelColor, b.unselectedLabelColor, t),
      unselectedLabelStyle:
          TextStyle.lerp(a.unselectedLabelStyle, b.unselectedLabelStyle, t),
    );
  }

  @override
  int get hashCode {
    return hashValues(
      indicator,
      indicatorColor,
      indicatorSize,
      labelColor,
      labelPadding,
      labelStyle,
      unselectedLabelColor,
      unselectedLabelStyle,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSTabBarThemeData &&
        other.indicator == indicator &&
        other.indicatorColor == indicatorColor &&
        other.indicatorSize == indicatorSize &&
        other.labelColor == labelColor &&
        other.labelPadding == labelPadding &&
        other.labelStyle == labelStyle &&
        other.unselectedLabelColor == unselectedLabelColor &&
        other.unselectedLabelStyle == unselectedLabelStyle;
  }
}

///
class DSTabBarTheme extends InheritedTheme {
  /// 造
  const DSTabBarTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSTabBarThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSTabBarTheme.of(context).merge(data);
        return DSTabBarTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSTabBarThemeData data;

  /// 上下文主题数据
  static DSTabBarThemeData of(BuildContext context) {
    final DSTabBarTheme? tabBarTheme =
        context.dependOnInheritedWidgetOfExactType<DSTabBarTheme>();
    return tabBarTheme?.data ?? DSTheme.of(context).tabBarThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSTabBarTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSTabBarTheme oldWidget) => data != oldWidget.data;
}
