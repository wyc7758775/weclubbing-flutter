part of 'switch.dart';

/// 开关主题数据
@immutable
class DSSwitchThemeData with Diagnosticable {
  /// 构造
  const DSSwitchThemeData({
    this.switchSize,
    this.switchWidth,
    this.switchHeight,
    this.switchPadding,
    this.switchActiveColor,
    this.switchInactiveColor,
    this.switchCircleColor,
    this.switchDuration,
    this.switchDisabledOpacity,
  });

  /// 亮色
  const DSSwitchThemeData.light({
    this.switchSize = 28,
    this.switchWidth = 54,
    this.switchHeight = 32,
    this.switchPadding = 2,
    this.switchActiveColor = const Color(0xFF2E6DFF),
    this.switchInactiveColor = const Color(0xFFF1F2F5),
    this.switchCircleColor = const Color(0xFFFFFFFF),
    this.switchDuration = 300,
    this.switchDisabledOpacity = 0.5,
  });

  /// 暗色
  const DSSwitchThemeData.dark({
    this.switchSize = 28,
    this.switchWidth = 54,
    this.switchHeight = 32,
    this.switchPadding = 2,
    this.switchActiveColor = const Color(0xFF2E6DFF),
    this.switchInactiveColor = const Color(0xFFF1F2F5),
    this.switchCircleColor = const Color(0xFFFFFFFF),
    this.switchDuration = 300,
    this.switchDisabledOpacity = 0.5,
  });

  /// 大小
  final double? switchSize;

  /// 宽度
  final double? switchWidth;

  /// 高度
  final double? switchHeight;

  /// 内边距
  final double? switchPadding;

  /// 开背景颜色
  final Color? switchActiveColor;

  /// 关背景颜色
  final Color? switchInactiveColor;

  /// 圆圈背景颜色
  final Color? switchCircleColor;

  /// 动画时间（毫秒）
  final int? switchDuration;

  /// 禁用透明度
  final double? switchDisabledOpacity;

  /// 复制
  DSSwitchThemeData copyWith({
    double? switchSize,
    double? switchWidth,
    double? switchHeight,
    double? switchPadding,
    Color? switchActiveColor,
    Color? switchInactiveColor,
    Color? switchCircleColor,
    int? switchDuration,
    double? switchDisabledOpacity,
  }) {
    return DSSwitchThemeData(
      switchSize: switchSize ?? this.switchSize,
      switchWidth: switchWidth ?? this.switchWidth,
      switchHeight: switchHeight ?? this.switchHeight,
      switchPadding: switchPadding ?? this.switchPadding,
      switchActiveColor: switchActiveColor ?? this.switchActiveColor,
      switchInactiveColor: switchInactiveColor ?? this.switchInactiveColor,
      switchCircleColor: switchCircleColor ?? this.switchCircleColor,
      switchDuration: switchDuration ?? this.switchDuration,
      switchDisabledOpacity:
          switchDisabledOpacity ?? this.switchDisabledOpacity,
    );
  }

  /// 合并
  DSSwitchThemeData merge(DSSwitchThemeData? other) {
    return copyWith(
      switchSize: other?.switchSize,
      switchWidth: other?.switchWidth,
      switchHeight: other?.switchHeight,
      switchPadding: other?.switchPadding,
      switchActiveColor: other?.switchActiveColor,
      switchInactiveColor: other?.switchInactiveColor,
      switchCircleColor: other?.switchCircleColor,
      switchDuration: other?.switchDuration,
      switchDisabledOpacity: other?.switchDisabledOpacity,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSSwitchThemeData lerp(
      DSSwitchThemeData? a, DSSwitchThemeData? b, double t) {
    return DSSwitchThemeData(
      switchSize: lerpDouble(a?.switchSize, b?.switchSize, t),
      switchWidth: lerpDouble(a?.switchWidth, b?.switchWidth, t),
      switchHeight: lerpDouble(a?.switchHeight, b?.switchHeight, t),
      switchPadding: lerpDouble(a?.switchPadding, b?.switchPadding, t),
      switchActiveColor:
          Color.lerp(a?.switchActiveColor, b?.switchActiveColor, t),
      switchInactiveColor:
          Color.lerp(a?.switchInactiveColor, b?.switchInactiveColor, t),
      switchCircleColor:
          Color.lerp(a?.switchCircleColor, b?.switchCircleColor, t),
      switchDuration:
          lerpDouble(a?.switchDuration, b?.switchDuration, t)?.toInt(),
      switchDisabledOpacity:
          lerpDouble(a?.switchDisabledOpacity, b?.switchDisabledOpacity, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      switchSize,
      switchWidth,
      switchHeight,
      switchPadding,
      switchActiveColor,
      switchInactiveColor,
      switchCircleColor,
      switchDuration,
      switchDisabledOpacity,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSSwitchThemeData &&
        other.switchSize == switchSize &&
        other.switchWidth == switchWidth &&
        other.switchHeight == switchHeight &&
        other.switchPadding == switchPadding &&
        other.switchActiveColor == switchActiveColor &&
        other.switchInactiveColor == switchInactiveColor &&
        other.switchCircleColor == switchCircleColor &&
        other.switchDuration == switchDuration &&
        other.switchDisabledOpacity == switchDisabledOpacity;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>('switchSize', switchSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('switchWidth', switchWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('switchHeight', switchHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('switchPadding', switchPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'switchActiveColor', switchActiveColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'switchInactiveColor', switchInactiveColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'switchCircleColor', switchCircleColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<int>('switchDuration', switchDuration,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'switchDisabledOpacity', switchDisabledOpacity,
        defaultValue: null));
  }
}

/// 开关主题
class DSSwitchTheme extends InheritedTheme {
  /// 构造
  const DSSwitchTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSSwitchThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSSwitchTheme.of(context).merge(data);
        return DSSwitchTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSSwitchThemeData data;

  /// 上下文主题数据
  static DSSwitchThemeData of(BuildContext context) {
    final DSSwitchTheme? switchTheme =
        context.dependOnInheritedWidgetOfExactType<DSSwitchTheme>();
    return switchTheme?.data ?? DSTheme.of(context).switchThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSSwitchTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSSwitchTheme oldWidget) => data != oldWidget.data;
}
