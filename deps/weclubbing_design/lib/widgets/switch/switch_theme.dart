part of 'switch.dart';

/// 开关主题数据
@immutable
class DSSwitchThemeData with Diagnosticable {
  /// 构造
  const DSSwitchThemeData({
    this.size,
    this.width,
    this.height,
    this.padding,
    this.activeColor,
    this.inactiveColor,
    this.circleColor,
    this.duration,
    this.disabledOpacity,
  });

  /// 亮色
  const DSSwitchThemeData.light({
    this.size = 28,
    this.width = 54,
    this.height = 32,
    this.padding = 2,
    this.activeColor = const Color(0xFF2E6DFF),
    this.inactiveColor = const Color(0xFFF1F2F5),
    this.circleColor = const Color(0xFFFFFFFF),
    this.duration = 300,
    this.disabledOpacity = 0.5,
  });

  /// 暗色
  const DSSwitchThemeData.dark({
    this.size = 28,
    this.width = 54,
    this.height = 32,
    this.padding = 2,
    this.activeColor = const Color(0xFF2E6DFF),
    this.inactiveColor = const Color(0xFFF1F2F5),
    this.circleColor = const Color(0xFFFFFFFF),
    this.duration = 300,
    this.disabledOpacity = 0.5,
  });

  /// 大小
  final double? size;

  /// 宽度
  final double? width;

  /// 高度
  final double? height;

  /// 内边距
  final double? padding;

  /// 开背景颜色
  final Color? activeColor;

  /// 关背景颜色
  final Color? inactiveColor;

  /// 圆圈背景颜色
  final Color? circleColor;

  /// 动画时间（毫秒）
  final int? duration;

  /// 禁用透明度
  final double? disabledOpacity;

  /// 复制
  DSSwitchThemeData copyWith({
    double? size,
    double? width,
    double? height,
    double? padding,
    Color? activeColor,
    Color? inactiveColor,
    Color? circleColor,
    int? duration,
    double? disabledOpacity,
  }) {
    return DSSwitchThemeData(
      size: size ?? this.size,
      width: width ?? this.width,
      height: height ?? this.height,
      padding: padding ?? this.padding,
      activeColor: activeColor ?? this.activeColor,
      inactiveColor: inactiveColor ?? this.inactiveColor,
      circleColor: circleColor ?? this.circleColor,
      duration: duration ?? this.duration,
      disabledOpacity: disabledOpacity ?? this.disabledOpacity,
    );
  }

  /// 合并
  DSSwitchThemeData merge(DSSwitchThemeData? other) {
    return copyWith(
      size: other?.size,
      width: other?.width,
      height: other?.height,
      padding: other?.padding,
      activeColor: other?.activeColor,
      inactiveColor: other?.inactiveColor,
      circleColor: other?.circleColor,
      duration: other?.duration,
      disabledOpacity: other?.disabledOpacity,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSSwitchThemeData lerp(
      DSSwitchThemeData? a, DSSwitchThemeData? b, double t) {
    return DSSwitchThemeData(
      size: lerpDouble(a?.size, b?.size, t),
      width: lerpDouble(a?.width, b?.width, t),
      height: lerpDouble(a?.height, b?.height, t),
      padding: lerpDouble(a?.padding, b?.padding, t),
      activeColor: Color.lerp(a?.activeColor, b?.activeColor, t),
      inactiveColor: Color.lerp(a?.inactiveColor, b?.inactiveColor, t),
      circleColor: Color.lerp(a?.circleColor, b?.circleColor, t),
      duration: lerpDouble(a?.duration, b?.duration, t)?.toInt(),
      disabledOpacity: lerpDouble(a?.disabledOpacity, b?.disabledOpacity, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      size,
      width,
      height,
      padding,
      activeColor,
      inactiveColor,
      circleColor,
      duration,
      disabledOpacity,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSSwitchThemeData &&
        other.size == size &&
        other.width == width &&
        other.height == height &&
        other.padding == padding &&
        other.activeColor == activeColor &&
        other.inactiveColor == inactiveColor &&
        other.circleColor == circleColor &&
        other.duration == duration &&
        other.disabledOpacity == disabledOpacity;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
        .add(DiagnosticsProperty<double>('size', size, defaultValue: null));
    properties
        .add(DiagnosticsProperty<double>('width', width, defaultValue: null));
    properties
        .add(DiagnosticsProperty<double>('height', height, defaultValue: null));
    properties.add(
        DiagnosticsProperty<double>('padding', padding, defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('activeColor', activeColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('inactiveColor', inactiveColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('circleColor', circleColor,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<int>('duration', duration, defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'disabledOpacity', disabledOpacity,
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
