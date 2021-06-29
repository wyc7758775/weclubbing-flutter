part of 'popover.dart';

/// 气泡弹框主题
@immutable
class DSPopoverThemeData with Diagnosticable {
  ///
  DSPopoverThemeData({
    this.popoverMaxWidth,
    this.popoverMaxHeight,
    this.popoverArrowWidth,
    this.popoverArrowHeight,
    this.popoverBorderRadius,
    this.popoverBorderColor,
    this.popoverBorderWidth,
    this.popoverBackgroundColor,
    this.popoverActionWidth,
    this.popoverActionHeight,
    this.popoverActionPadding,
    this.popoverActionMargin,
    this.popoverActionIconSize,
    this.popoverActionIconColor,
    this.popoverActionFontSize,
    this.popoverActionTextColor,
    this.popoverActionActiveColor,
  });

  /// 亮色
  const DSPopoverThemeData.light({
    this.popoverMaxWidth = 164,
    this.popoverMaxHeight = 248,
    this.popoverArrowWidth = 12,
    this.popoverArrowHeight = 6,
    this.popoverBorderRadius = 12,
    this.popoverBorderColor = const Color(0xFFF1F2F5),
    this.popoverBorderWidth = 0.5,
    this.popoverBackgroundColor = const Color(0xFFFFFFFF),
    this.popoverActionWidth = 164,
    this.popoverActionHeight = 48,
    this.popoverActionPadding =
        const EdgeInsets.symmetric(vertical: 14, horizontal: 36),
    this.popoverActionIconSize = 20,
    this.popoverActionIconColor = const Color(0xFF27292B),
    this.popoverActionMargin = const EdgeInsets.only(right: 16),
    this.popoverActionFontSize = 14,
    this.popoverActionTextColor = const Color(0xFF27292B),
    this.popoverActionActiveColor = const Color(0xFFF7F8FA),
  });

  /// 暗色
  const DSPopoverThemeData.dark({
    this.popoverMaxWidth = 164,
    this.popoverMaxHeight = 248,
    this.popoverArrowWidth = 12,
    this.popoverArrowHeight = 6,
    this.popoverBorderRadius = 12,
    this.popoverBorderColor = const Color(0xFFF1F2F5),
    this.popoverBorderWidth = 0.5,
    this.popoverBackgroundColor = const Color(0xFFFFFFFF),
    this.popoverActionWidth = 164,
    this.popoverActionHeight = 48,
    this.popoverActionPadding =
        const EdgeInsets.symmetric(vertical: 14, horizontal: 36),
    this.popoverActionMargin = const EdgeInsets.only(right: 16),
    this.popoverActionIconSize = 20,
    this.popoverActionIconColor = const Color(0xFF27292B),
    this.popoverActionFontSize = 14,
    this.popoverActionTextColor = const Color(0xFF27292B),
    this.popoverActionActiveColor = const Color(0xFFF7F8FA),
  });

  /// 最大宽度
  final double? popoverMaxWidth;

  /// 最大高度
  final double? popoverMaxHeight;

  /// 箭头宽度
  final double? popoverArrowWidth;

  /// 箭头高度
  final double? popoverArrowHeight;

  /// 圆角
  final double? popoverBorderRadius;

  /// 边框颜色
  final Color? popoverBorderColor;

  /// 边框宽度
  final double? popoverBorderWidth;

  /// 背景颜色
  final Color? popoverBackgroundColor;

  /// 选项宽度
  final double? popoverActionWidth;

  /// 选项高度
  final double? popoverActionHeight;

  /// 选项内边距
  final EdgeInsets? popoverActionPadding;

  /// 选项图标外边距
  final EdgeInsets? popoverActionMargin;

  /// 选项图标大小
  final double? popoverActionIconSize;

  /// 选项图标颜色
  final Color? popoverActionIconColor;

  /// 选项字体大小
  final double? popoverActionFontSize;

  /// 选项字体颜色
  final Color? popoverActionTextColor;

  /// 选项字体颜色
  final Color? popoverActionActiveColor;

  /// 复制
  DSPopoverThemeData copyWith({
    double? popoverMaxWidth,
    double? popoverMaxHeight,
    double? popoverArrowWidth,
    double? popoverArrowHeight,
    double? popoverBorderRadius,
    Color? popoverBorderColor,
    double? popoverBorderWidth,
    Color? popoverBackgroundColor,
    double? popoverActionWidth,
    double? popoverActionHeight,
    EdgeInsets? popoverActionPadding,
    EdgeInsets? popoverActionMargin,
    double? popoverActionIconSize,
    Color? popoverActionIconColor,
    double? popoverActionFontSize,
    Color? popoverActionTextColor,
    Color? popoverActionActiveColor,
  }) {
    return DSPopoverThemeData(
      popoverMaxWidth: popoverMaxWidth ?? this.popoverMaxWidth,
      popoverMaxHeight: popoverMaxHeight ?? this.popoverMaxHeight,
      popoverArrowWidth: popoverArrowWidth ?? this.popoverArrowWidth,
      popoverArrowHeight: popoverArrowHeight ?? this.popoverArrowHeight,
      popoverBorderRadius: popoverBorderRadius ?? this.popoverBorderRadius,
      popoverBorderColor: popoverBorderColor ?? this.popoverBorderColor,
      popoverBorderWidth: popoverBorderWidth ?? this.popoverBorderWidth,
      popoverBackgroundColor:
          popoverBackgroundColor ?? this.popoverBackgroundColor,
      popoverActionWidth: popoverActionWidth ?? this.popoverActionWidth,
      popoverActionHeight: popoverActionHeight ?? this.popoverActionHeight,
      popoverActionPadding: popoverActionPadding ?? this.popoverActionPadding,
      popoverActionMargin: popoverActionMargin ?? this.popoverActionMargin,
      popoverActionIconSize:
          popoverActionIconSize ?? this.popoverActionIconSize,
      popoverActionIconColor:
          popoverActionIconColor ?? this.popoverActionIconColor,
      popoverActionFontSize:
          popoverActionFontSize ?? this.popoverActionFontSize,
      popoverActionTextColor:
          popoverActionTextColor ?? this.popoverActionTextColor,
      popoverActionActiveColor:
          popoverActionActiveColor ?? this.popoverActionActiveColor,
    );
  }

  /// 合并
  DSPopoverThemeData merge(DSPopoverThemeData? other) {
    return copyWith(
      popoverMaxWidth: other?.popoverMaxWidth,
      popoverMaxHeight: other?.popoverMaxHeight,
      popoverArrowWidth: other?.popoverArrowWidth,
      popoverArrowHeight: other?.popoverArrowHeight,
      popoverBorderRadius: other?.popoverBorderRadius,
      popoverBorderColor: other?.popoverBorderColor,
      popoverBorderWidth: other?.popoverBorderWidth,
      popoverBackgroundColor: other?.popoverBackgroundColor,
      popoverActionWidth: other?.popoverActionWidth,
      popoverActionHeight: other?.popoverActionHeight,
      popoverActionPadding: other?.popoverActionPadding,
      popoverActionMargin: other?.popoverActionMargin,
      popoverActionIconSize: other?.popoverActionIconSize,
      popoverActionIconColor: other?.popoverActionIconColor,
      popoverActionFontSize: other?.popoverActionFontSize,
      popoverActionTextColor: other?.popoverActionTextColor,
      popoverActionActiveColor: other?.popoverActionActiveColor,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSPopoverThemeData lerp(
      DSPopoverThemeData? a, DSPopoverThemeData? b, double t) {
    return DSPopoverThemeData(
      popoverMaxWidth: lerpDouble(a?.popoverMaxWidth, b?.popoverMaxWidth, t),
      popoverMaxHeight: lerpDouble(a?.popoverMaxHeight, b?.popoverMaxHeight, t),
      popoverArrowWidth:
          lerpDouble(a?.popoverArrowWidth, b?.popoverArrowWidth, t),
      popoverArrowHeight:
          lerpDouble(a?.popoverArrowHeight, b?.popoverArrowHeight, t),
      popoverBorderRadius:
          lerpDouble(a?.popoverBorderRadius, b?.popoverBorderRadius, t),
      popoverBorderColor:
          Color.lerp(a?.popoverBorderColor, b?.popoverBorderColor, t),
      popoverBorderWidth:
          lerpDouble(a?.popoverBorderWidth, b?.popoverBorderWidth, t),
      popoverBackgroundColor:
          Color.lerp(a?.popoverBackgroundColor, b?.popoverBackgroundColor, t),
      popoverActionWidth:
          lerpDouble(a?.popoverActionWidth, b?.popoverActionWidth, t),
      popoverActionHeight:
          lerpDouble(a?.popoverActionHeight, b?.popoverActionHeight, t),
      popoverActionPadding:
          EdgeInsets.lerp(a?.popoverActionPadding, b?.popoverActionPadding, t),
      popoverActionMargin:
          EdgeInsets.lerp(a?.popoverActionMargin, b?.popoverActionMargin, t),
      popoverActionIconSize:
          lerpDouble(a?.popoverActionIconSize, b?.popoverActionIconSize, t),
      popoverActionIconColor:
          Color.lerp(a?.popoverActionIconColor, b?.popoverActionIconColor, t),
      popoverActionFontSize:
          lerpDouble(a?.popoverActionFontSize, b?.popoverActionFontSize, t),
      popoverActionTextColor:
          Color.lerp(a?.popoverActionTextColor, b?.popoverActionTextColor, t),
      popoverActionActiveColor: Color.lerp(
          a?.popoverActionActiveColor, b?.popoverActionActiveColor, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      popoverMaxWidth,
      popoverMaxHeight,
      popoverArrowWidth,
      popoverArrowHeight,
      popoverBorderRadius,
      popoverBorderColor,
      popoverBorderWidth,
      popoverBackgroundColor,
      popoverActionWidth,
      popoverActionHeight,
      popoverActionPadding,
      popoverActionMargin,
      popoverActionIconSize,
      popoverActionIconColor,
      popoverActionFontSize,
      popoverActionTextColor,
      popoverActionActiveColor,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSPopoverThemeData &&
        other.popoverMaxWidth == popoverMaxWidth &&
        other.popoverMaxHeight == popoverMaxHeight &&
        other.popoverArrowWidth == popoverArrowWidth &&
        other.popoverArrowHeight == popoverArrowHeight &&
        other.popoverBorderRadius == popoverBorderRadius &&
        other.popoverBorderColor == popoverBorderColor &&
        other.popoverBorderWidth == popoverBorderWidth &&
        other.popoverBackgroundColor == popoverBackgroundColor &&
        other.popoverActionWidth == popoverActionWidth &&
        other.popoverActionHeight == popoverActionHeight &&
        other.popoverActionPadding == popoverActionPadding &&
        other.popoverActionMargin == popoverActionMargin &&
        other.popoverActionIconSize == popoverActionIconSize &&
        other.popoverActionIconColor == popoverActionIconColor &&
        other.popoverActionFontSize == popoverActionFontSize &&
        other.popoverActionTextColor == popoverActionTextColor &&
        other.popoverActionActiveColor == popoverActionActiveColor;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>(
        'popoverMaxWidth', popoverMaxWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'popoverMaxHeight', popoverMaxHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'popoverArrowWidth', popoverArrowWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'popoverArrowHeight', popoverArrowHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'popoverBorderRadius', popoverBorderRadius,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'popoverBorderColor', popoverBorderColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'popoverBorderWidth', popoverBorderWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'popoverBackgroundColor', popoverBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'popoverActionWidth', popoverActionWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'popoverActionHeight', popoverActionHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'popoverActionPadding', popoverActionPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'popoverActionMargin', popoverActionMargin,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'popoverActionIconSize', popoverActionIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'popoverActionIconColor', popoverActionIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'popoverActionFontSize', popoverActionFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'popoverActionTextColor', popoverActionTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'popoverActionActiveColor', popoverActionActiveColor,
        defaultValue: null));
  }
}

/// 导航栏主题
class DSPopoverTheme extends InheritedTheme {
  /// 构造
  const DSPopoverTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSPopoverThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSPopoverTheme.of(context).merge(data);
        return DSPopoverTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSPopoverThemeData data;

  /// 上下文主题数据
  static DSPopoverThemeData of(BuildContext context) {
    final DSPopoverTheme? popoverTheme =
        context.dependOnInheritedWidgetOfExactType<DSPopoverTheme>();
    return popoverTheme?.data ?? DSTheme.of(context).popoverThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSPopoverTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSPopoverTheme oldWidget) => data != oldWidget.data;
}
