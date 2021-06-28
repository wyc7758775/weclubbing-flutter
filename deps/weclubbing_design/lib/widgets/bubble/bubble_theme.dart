part of 'bubble.dart';

/// 气泡框主题数据
@immutable
class DSBubbleThemeData with Diagnosticable {
  /// 构造
  const DSBubbleThemeData({
    this.arrowWidth,
    this.arrowHeight,
    this.arrowOffset,
    this.arrowRadius,
    this.backgroundColor,
    this.radius,
    this.borderColor,
    this.borderWidth,
    this.elevation,
    this.shadowColor,
    this.padding,
    this.margin,
  });

  /// 亮色
  const DSBubbleThemeData.light({
    this.arrowWidth = 10,
    this.arrowHeight = 10,
    this.arrowOffset = 0,
    this.arrowRadius = 2,
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.radius = 5,
    this.borderColor = const Color(0xFF2E6DFF),
    this.borderWidth = 0.5,
    this.elevation = 0,
    this.shadowColor = Colors.transparent,
    this.padding = const EdgeInsets.all(10),
    this.margin = EdgeInsets.zero,
  });

  /// 暗色
  const DSBubbleThemeData.dark({
    this.arrowWidth = 10,
    this.arrowHeight = 10,
    this.arrowOffset = 0,
    this.arrowRadius = 2,
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.radius = 5,
    this.borderColor = const Color(0xFF2E6DFF),
    this.borderWidth = 0.5,
    this.elevation = 0,
    this.shadowColor = Colors.transparent,
    this.padding = const EdgeInsets.all(10),
    this.margin = EdgeInsets.zero,
  });

  /// 箭头宽度
  final double? arrowWidth;

  /// 箭头高度
  final double? arrowHeight;

  /// 箭头偏移
  final double? arrowOffset;

  /// 箭头圆角
  final double? arrowRadius;

  /// 背景颜色
  final Color? backgroundColor;

  /// 圆角
  final double? radius;

  /// 边框颜色
  final Color? borderColor;

  /// 边框宽度
  final double? borderWidth;

  /// 阴影
  final double? elevation;

  /// 阴影颜色
  final Color? shadowColor;

  /// 内边距
  final EdgeInsets? padding;

  /// 外边距
  final EdgeInsets? margin;

  /// 拷贝
  DSBubbleThemeData copyWith({
    double? arrowWidth,
    double? arrowHeight,
    double? arrowOffset,
    double? arrowRadius,
    Color? backgroundColor,
    double? radius,
    Color? borderColor,
    double? borderWidth,
    double? elevation,
    Color? shadowColor,
    EdgeInsets? padding,
    EdgeInsets? margin,
  }) {
    return DSBubbleThemeData(
      arrowWidth: arrowWidth ?? this.arrowWidth,
      arrowHeight: arrowHeight ?? this.arrowHeight,
      arrowOffset: arrowOffset ?? this.arrowOffset,
      arrowRadius: arrowRadius ?? this.arrowRadius,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      radius: radius ?? this.radius,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      elevation: elevation ?? this.elevation,
      shadowColor: shadowColor ?? this.shadowColor,
      padding: padding ?? this.padding,
      margin: margin ?? this.margin,
    );
  }

  /// 合并
  DSBubbleThemeData merge(DSBubbleThemeData? other) {
    return copyWith(
      arrowWidth: other?.arrowWidth,
      arrowHeight: other?.arrowHeight,
      arrowOffset: other?.arrowOffset,
      arrowRadius: other?.arrowRadius,
      backgroundColor: other?.backgroundColor,
      radius: other?.radius,
      borderColor: other?.borderColor,
      borderWidth: other?.borderWidth,
      elevation: other?.elevation,
      shadowColor: other?.shadowColor,
      padding: other?.padding,
      margin: other?.margin,
    );
  }

  /// 线性插值
// ignore: prefer_constructors_over_static_methods
  static DSBubbleThemeData lerp(
      DSBubbleThemeData? a, DSBubbleThemeData? b, double t) {
    return DSBubbleThemeData(
      arrowWidth: lerpDouble(a?.arrowWidth, b?.arrowWidth, t),
      arrowHeight: lerpDouble(a?.arrowHeight, b?.arrowHeight, t),
      arrowOffset: lerpDouble(a?.arrowOffset, b?.arrowOffset, t),
      arrowRadius: lerpDouble(a?.arrowRadius, b?.arrowRadius, t),
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      radius: lerpDouble(a?.radius, b?.radius, t),
      borderColor: Color.lerp(a?.borderColor, b?.borderColor, t),
      borderWidth: lerpDouble(a?.borderWidth, b?.borderWidth, t),
      elevation: lerpDouble(a?.elevation, b?.elevation, t),
      shadowColor: Color.lerp(a?.shadowColor, b?.shadowColor, t),
      padding: EdgeInsets.lerp(a?.padding, b?.padding, t),
      margin: EdgeInsets.lerp(a?.margin, b?.margin, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      arrowWidth,
      arrowHeight,
      arrowOffset,
      arrowRadius,
      backgroundColor,
      radius,
      borderColor,
      borderWidth,
      elevation,
      shadowColor,
      padding,
      margin,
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
    return other is DSBubbleThemeData &&
        other.arrowWidth == arrowWidth &&
        other.arrowHeight == arrowHeight &&
        other.arrowOffset == arrowOffset &&
        other.arrowRadius == arrowRadius &&
        other.backgroundColor == backgroundColor &&
        other.radius == radius &&
        other.borderColor == borderColor &&
        other.borderWidth == borderWidth &&
        other.elevation == elevation &&
        other.shadowColor == shadowColor &&
        other.padding == padding &&
        other.margin == margin;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties.add(DiagnosticsProperty<double>('arrowWidth', arrowWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('arrowHeight', arrowHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('arrowOffset', arrowOffset,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('arrowRadius', arrowRadius,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'backgroundColor', backgroundColor,
        defaultValue: null));
    properties
        .add(DiagnosticsProperty<double>('radius', radius, defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('borderColor', borderColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderWidth', borderWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('elevation', elevation,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('shadowColor', shadowColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>('padding', padding,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<EdgeInsets>('margin', margin, defaultValue: null));
    super.debugFillProperties(properties);
  }
}

/// 徽标主题
class DSBubbleTheme extends InheritedTheme {
  /// 构造
  const DSBubbleTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSBubbleThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        return DSBubbleTheme(
          key: key,
          data: DSBubbleTheme.of(context).merge(data),
          child: child,
        );
      },
    );
  }

  /// 主题数据
  final DSBubbleThemeData data;

  /// 上下文搜索
  static DSBubbleThemeData of(BuildContext context) {
    final DSBubbleTheme? bubbleTheme =
        context.dependOnInheritedWidgetOfExactType<DSBubbleTheme>();
    return bubbleTheme?.data ?? DSTheme.of(context).bubbleThemeData;
  }

  @override
  bool updateShouldNotify(DSBubbleTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSBubbleTheme(data: data, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
