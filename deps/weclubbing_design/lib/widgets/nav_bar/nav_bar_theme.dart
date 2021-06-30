part of 'nav_bar.dart';

/// 导航栏主题数据
@immutable
class DSNavBarThemeData with Diagnosticable {
  /// 构造
  const DSNavBarThemeData({
    this.navBarHeight,
    this.navBarBackgroundColor,
    this.navBarLeadingIconSize,
    this.navBarLeadingIconColor,
    this.navBarTitleFontSize,
    this.navBarTitleTextColor,
  });

  /// 亮色
  const DSNavBarThemeData.light({
    this.navBarHeight = 44.0,
    this.navBarBackgroundColor = const Color(0xFFFFFFFF),
    this.navBarLeadingIconSize = 16.0,
    this.navBarLeadingIconColor = const Color(0xFF27292B),
    this.navBarTitleFontSize = 18,
    this.navBarTitleTextColor = const Color(0xFF27292B),
  });

  /// 暗色
  const DSNavBarThemeData.dark({
    this.navBarHeight = 44.0,
    this.navBarBackgroundColor = const Color(0xFFFFFFFF),
    this.navBarLeadingIconSize = 16.0,
    this.navBarLeadingIconColor = const Color(0xFF27292B),
    this.navBarTitleFontSize = 18,
    this.navBarTitleTextColor = const Color(0xFF27292B),
  });

  /// 高
  final double? navBarHeight;

  /// 背景颜色
  final Color? navBarBackgroundColor;

  /// 左侧图标大小
  final double? navBarLeadingIconSize;

  /// 左侧图标颜色
  final Color? navBarLeadingIconColor;

  /// 标题字体大小
  final double? navBarTitleFontSize;

  /// 标题字体颜色
  final Color? navBarTitleTextColor;

  /// 复制
  DSNavBarThemeData copyWith({
    double? navBarHeight,
    Color? navBarBackgroundColor,
    double? navBarLeadingIconSize,
    Color? navBarLeadingIconColor,
    double? navBarTitleFontSize,
    Color? navBarTitleTextColor,
  }) {
    return DSNavBarThemeData(
      navBarHeight: navBarHeight ?? this.navBarHeight,
      navBarBackgroundColor:
          navBarBackgroundColor ?? this.navBarBackgroundColor,
      navBarLeadingIconSize:
          navBarLeadingIconSize ?? this.navBarLeadingIconSize,
      navBarLeadingIconColor:
          navBarLeadingIconColor ?? this.navBarLeadingIconColor,
      navBarTitleFontSize: navBarTitleFontSize ?? this.navBarTitleFontSize,
      navBarTitleTextColor: navBarTitleTextColor ?? this.navBarTitleTextColor,
    );
  }

  /// 合并
  DSNavBarThemeData merge(DSNavBarThemeData? other) {
    return copyWith(
      navBarHeight: other?.navBarHeight,
      navBarBackgroundColor: other?.navBarBackgroundColor,
      navBarLeadingIconSize: other?.navBarLeadingIconSize,
      navBarLeadingIconColor: other?.navBarLeadingIconColor,
      navBarTitleFontSize: other?.navBarTitleFontSize,
      navBarTitleTextColor: other?.navBarTitleTextColor,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSNavBarThemeData lerp(
      DSNavBarThemeData? a, DSNavBarThemeData? b, double t) {
    return DSNavBarThemeData(
      navBarHeight: lerpDouble(a?.navBarHeight, b?.navBarHeight, t),
      navBarBackgroundColor:
          Color.lerp(a?.navBarBackgroundColor, b?.navBarBackgroundColor, t),
      navBarLeadingIconSize:
          lerpDouble(a?.navBarLeadingIconSize, b?.navBarLeadingIconSize, t),
      navBarLeadingIconColor:
          Color.lerp(a?.navBarLeadingIconColor, b?.navBarLeadingIconColor, t),
      navBarTitleFontSize:
          lerpDouble(a?.navBarTitleFontSize, b?.navBarTitleFontSize, t),
      navBarTitleTextColor:
          Color.lerp(a?.navBarTitleTextColor, b?.navBarTitleTextColor, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      navBarHeight,
      navBarBackgroundColor,
      navBarLeadingIconSize,
      navBarLeadingIconColor,
      navBarTitleFontSize,
      navBarTitleTextColor,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSNavBarThemeData &&
        other.navBarHeight == navBarHeight &&
        other.navBarBackgroundColor == navBarBackgroundColor &&
        other.navBarLeadingIconSize == navBarLeadingIconSize &&
        other.navBarLeadingIconColor == navBarLeadingIconColor &&
        other.navBarTitleFontSize == navBarTitleFontSize &&
        other.navBarTitleTextColor == navBarTitleTextColor;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>('navBarHeight', navBarHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'navBarBackgroundColor', navBarBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'navBarLeadingIconSize', navBarLeadingIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'navBarLeadingIconColor', navBarLeadingIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'navBarTitleFontSize', navBarTitleFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'navBarTitleTextColor', navBarTitleTextColor,
        defaultValue: null));
  }
}

/// 导航栏主题
class DSNavBarTheme extends InheritedTheme {
  /// 构造
  const DSNavBarTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSNavBarThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSNavBarTheme.of(context).merge(data);
        return DSNavBarTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSNavBarThemeData data;

  /// 上下文主题数据
  static DSNavBarThemeData of(BuildContext context) {
    final DSNavBarTheme? navBarTheme =
        context.dependOnInheritedWidgetOfExactType<DSNavBarTheme>();
    return navBarTheme?.data ?? DSTheme.of(context).navBarThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSNavBarTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSNavBarTheme oldWidget) => data != oldWidget.data;
}
