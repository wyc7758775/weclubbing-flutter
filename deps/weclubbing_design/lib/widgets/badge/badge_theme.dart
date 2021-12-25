part of 'badge.dart';

/// 徽标主题数据
@immutable
class DSBadgeThemeData with Diagnosticable {
  /// 构造
  const DSBadgeThemeData({
    this.badgeSize,
    this.badgeColor,
    this.badgePadding,
    this.badgeFontSize,
    this.badgeBorderRadius,
    this.badgeBorderWidth,
    this.badgeBorderColor,
    this.badgeBackgroundColor,
    this.badgeDotColor,
    this.badgeDotSize,
  });

  /// 亮色
  const DSBadgeThemeData.light({
    this.badgeSize = 18,
    this.badgeColor = const Color(0xFFF1F2F5),
    this.badgePadding = const EdgeInsets.symmetric(horizontal: 2),
    this.badgeFontSize = 11,
    this.badgeBorderRadius = 999,
    this.badgeBorderWidth = 0,
    this.badgeBorderColor = Colors.transparent,
    this.badgeBackgroundColor = const Color(0xFFFF3B30),
    this.badgeDotColor = const Color(0xFFFF3B30),
    this.badgeDotSize = 6,
  });

  /// 暗色
  const DSBadgeThemeData.dark({
    this.badgeSize = 18,
    this.badgeColor = const Color(0xFFF1F2F5),
    this.badgePadding = const EdgeInsets.symmetric(horizontal: 2),
    this.badgeFontSize = 11,
    this.badgeBorderRadius = 999,
    this.badgeBorderWidth = 0,
    this.badgeBorderColor = Colors.transparent,
    this.badgeBackgroundColor = const Color(0xFFFF3B30),
    this.badgeDotColor = const Color(0xFFFF3B30),
    this.badgeDotSize = 6,
  });

  /// 尺寸
  final double? badgeSize;

  /// 颜色
  final Color? badgeColor;

  /// 内边距
  final EdgeInsets? badgePadding;

  /// 字体大小
  final double? badgeFontSize;

  /// 边框圆角
  final double? badgeBorderRadius;

  /// 边框宽度
  final double? badgeBorderWidth;

  /// 边框颜色
  final Color? badgeBorderColor;

  /// 背景颜色
  final Color? badgeBackgroundColor;

  /// 点颜色
  final Color? badgeDotColor;

  /// 点尺寸
  final double? badgeDotSize;

  /// 拷贝
  DSBadgeThemeData copyWith({
    double? badgeSize,
    Color? badgeColor,
    EdgeInsets? badgePadding,
    double? badgeFontSize,
    double? badgeBorderRadius,
    double? badgeBorderWidth,
    Color? badgeBorderColor,
    Color? badgeBackgroundColor,
    Color? badgeDotColor,
    double? badgeDotSize,
  }) {
    return DSBadgeThemeData(
      badgeSize: badgeSize ?? this.badgeSize,
      badgeColor: badgeColor ?? this.badgeColor,
      badgePadding: badgePadding ?? this.badgePadding,
      badgeFontSize: badgeFontSize ?? this.badgeFontSize,
      badgeBorderRadius: badgeBorderRadius ?? this.badgeBorderRadius,
      badgeBorderWidth: badgeBorderWidth ?? this.badgeBorderWidth,
      badgeBorderColor: badgeBorderColor ?? this.badgeBorderColor,
      badgeBackgroundColor: badgeBackgroundColor ?? this.badgeBackgroundColor,
      badgeDotColor: badgeDotColor ?? this.badgeDotColor,
      badgeDotSize: badgeDotSize ?? this.badgeDotSize,
    );
  }

  /// 合并
  DSBadgeThemeData merge(DSBadgeThemeData? other) {
    return copyWith(
      badgeSize: other?.badgeSize,
      badgeColor: other?.badgeColor,
      badgePadding: other?.badgePadding,
      badgeFontSize: other?.badgeFontSize,
      badgeBorderRadius: other?.badgeBorderRadius,
      badgeBorderWidth: other?.badgeBorderWidth,
      badgeBorderColor: other?.badgeBorderColor,
      badgeBackgroundColor: other?.badgeBackgroundColor,
      badgeDotColor: other?.badgeDotColor,
      badgeDotSize: other?.badgeDotSize,
    );
  }

  /// 线性插值
// ignore: prefer_constructors_over_static_methods
  static DSBadgeThemeData lerp(
      DSBadgeThemeData? a, DSBadgeThemeData? b, double t) {
    return DSBadgeThemeData(
      badgeSize: lerpDouble(a?.badgeSize, b?.badgeSize, t),
      badgeColor: Color.lerp(a?.badgeColor, b?.badgeColor, t),
      badgePadding: EdgeInsets.lerp(a?.badgePadding, b?.badgePadding, t),
      badgeFontSize: lerpDouble(a?.badgeFontSize, b?.badgeFontSize, t),
      badgeBorderRadius:
          lerpDouble(a?.badgeBorderRadius, b?.badgeBorderRadius, t),
      badgeBorderWidth: lerpDouble(a?.badgeBorderWidth, b?.badgeBorderWidth, t),
      badgeBorderColor: Color.lerp(a?.badgeBorderColor, b?.badgeBorderColor, t),
      badgeBackgroundColor:
          Color.lerp(a?.badgeBackgroundColor, b?.badgeBackgroundColor, t),
      badgeDotColor: Color.lerp(a?.badgeDotColor, b?.badgeDotColor, t),
      badgeDotSize: lerpDouble(a?.badgeDotSize, b?.badgeDotSize, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      badgeSize,
      badgeColor,
      badgePadding,
      badgeFontSize,
      badgeBorderRadius,
      badgeBorderWidth,
      badgeBorderColor,
      badgeBackgroundColor,
      badgeDotColor,
      badgeDotSize,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is DSBadgeThemeData &&
        other.badgeSize == badgeSize &&
        other.badgeColor == badgeColor &&
        other.badgePadding == badgePadding &&
        other.badgeFontSize == badgeFontSize &&
        other.badgeBorderRadius == badgeBorderRadius &&
        other.badgeBorderWidth == badgeBorderWidth &&
        other.badgeBorderColor == badgeBorderColor &&
        other.badgeBackgroundColor == badgeBackgroundColor &&
        other.badgeDotColor == badgeDotColor &&
        other.badgeDotSize == badgeDotSize;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties.add(DiagnosticsProperty<double>('badgeSize', badgeSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('badgeColor', badgeColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>('badgePadding', badgePadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('badgeFontSize', badgeFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'badgeBorderRadius', badgeBorderRadius,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'badgeBorderWidth', badgeBorderWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'badgeBorderColor', badgeBorderColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'badgeBackgroundColor', badgeBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('badgeDotColor', badgeDotColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('badgeDotSize', badgeDotSize,
        defaultValue: null));
    super.debugFillProperties(properties);
  }
}

/// 徽标主题
class DSBadgeTheme extends InheritedTheme {
  /// 构造
  const DSBadgeTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSBadgeThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        return DSBadgeTheme(
          key: key,
          data: DSBadgeTheme.of(context).merge(data),
          child: child,
        );
      },
    );
  }

  /// 主题数据
  final DSBadgeThemeData data;

  /// 上下文搜索
  static DSBadgeThemeData of(BuildContext context) {
    final DSBadgeTheme? badgeTheme =
        context.dependOnInheritedWidgetOfExactType<DSBadgeTheme>();
    return badgeTheme?.data ?? DSTheme.of(context).badgeThemeData;
  }

  @override
  bool updateShouldNotify(DSBadgeTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSBadgeTheme(data: data, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
