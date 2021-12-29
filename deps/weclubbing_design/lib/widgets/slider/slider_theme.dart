part of 'slider.dart';

/// 滑块主题数据
@immutable
class DSSliderThemeData with Diagnosticable {
  /// 构造
  const DSSliderThemeData({
    this.trackHeight,
    this.activeTrackColor,
    this.inactiveTrackColor,
    this.disabledActiveTrackColor,
    this.disabledInactiveTrackColor,
    this.activeTickMarkColor,
    this.inactiveTickMarkColor,
    this.disabledActiveTickMarkColor,
    this.disabledInactiveTickMarkColor,
    this.thumbColor,
    this.overlappingShapeStrokeColor,
    this.disabledThumbColor,
    this.overlayColor,
    this.valueIndicatorColor,
    this.overlayShape,
    this.tickMarkShape,
    this.thumbShape,
    this.trackShape,
    this.valueIndicatorShape,
    this.rangeTickMarkShape,
    this.rangeThumbShape,
    this.rangeTrackShape,
    this.rangeValueIndicatorShape,
    this.showValueIndicator,
    this.valueIndicatorTextStyle,
    this.minThumbSeparation,
    this.thumbSelector,
  });

  /// 亮色
  const DSSliderThemeData.light({
    this.trackHeight = 5,
    this.activeTrackColor = const Color(0xff2e6dff),
    this.inactiveTrackColor = const Color(0xff5abdff),
    this.disabledActiveTrackColor = const Color(0xff2e6dff),
    this.disabledInactiveTrackColor = const Color(0xff5abdff),
    this.activeTickMarkColor = Colors.white,
    this.inactiveTickMarkColor = Colors.white,
    this.disabledActiveTickMarkColor = Colors.white,
    this.disabledInactiveTickMarkColor = Colors.white,
    this.thumbColor = Colors.white,
    this.overlappingShapeStrokeColor = Colors.transparent,
    this.disabledThumbColor = Colors.white,
    this.overlayColor = Colors.transparent,
    this.valueIndicatorColor = const Color(0x80000000),
    this.overlayShape,
    this.tickMarkShape,
    this.thumbShape,
    this.trackShape,
    this.valueIndicatorShape,
    this.rangeTickMarkShape,
    this.rangeThumbShape,
    this.rangeTrackShape,
    this.rangeValueIndicatorShape,
    this.showValueIndicator,
    this.valueIndicatorTextStyle = const TextStyle(
      debugLabel: 'DSSliderThemeData.light valueIndicatorTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 13,
      fontWeight: ui.FontWeight.w500,
      color: Color(0xFFFFFFFF),
    ),
    this.minThumbSeparation,
    this.thumbSelector,
  });

  /// 暗色
  const DSSliderThemeData.dark({
    this.trackHeight = 5,
    this.activeTrackColor = const Color(0xff2e6dff),
    this.inactiveTrackColor = const Color(0xff5abdff),
    this.disabledActiveTrackColor = const Color(0xff2e6dff),
    this.disabledInactiveTrackColor = const Color(0xff5abdff),
    this.activeTickMarkColor = Colors.white,
    this.inactiveTickMarkColor = Colors.white,
    this.disabledActiveTickMarkColor = Colors.white,
    this.disabledInactiveTickMarkColor = Colors.white,
    this.thumbColor = Colors.white,
    this.overlappingShapeStrokeColor = Colors.transparent,
    this.disabledThumbColor = Colors.white,
    this.overlayColor = Colors.transparent,
    this.valueIndicatorColor = const Color(0x80000000),
    this.overlayShape,
    this.tickMarkShape,
    this.thumbShape,
    this.trackShape,
    this.valueIndicatorShape,
    this.rangeTickMarkShape,
    this.rangeThumbShape,
    this.rangeTrackShape,
    this.rangeValueIndicatorShape,
    this.showValueIndicator,
    this.valueIndicatorTextStyle = const TextStyle(
      debugLabel: 'DSSliderThemeData.dart valueIndicatorTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 13,
      fontWeight: ui.FontWeight.w500,
      color: Color(0xFFFFFFFF),
    ),
    this.minThumbSeparation,
    this.thumbSelector,
  });

  /// 轨道高度
  final double? trackHeight;

  /// 已滑过轨道的颜色
  final Color? activeTrackColor;

  /// 未滑过轨道的颜色
  final Color? inactiveTrackColor;

  /// 禁用时已滑过轨道的颜色
  final Color? disabledActiveTrackColor;

  /// 禁用时未滑过轨道的颜色
  final Color? disabledInactiveTrackColor;

  /// 已滑过分割点点颜色（设置divisions的值）
  final Color? activeTickMarkColor;

  /// 未滑过分割点点颜色（设置divisions的值）
  final Color? inactiveTickMarkColor;

  /// 禁用时下已滑过分割点点颜色（设置divisions的值）
  final Color? disabledActiveTickMarkColor;

  /// 禁用时下未滑过分割点点颜色（设置divisions的值）
  final Color? disabledInactiveTickMarkColor;

  /// 滑块颜色
  final Color? thumbColor;

  /// 滑块周围的形状边框颜色
  final Color? overlappingShapeStrokeColor;

  /// 禁用时滑块颜色
  final Color? disabledThumbColor;

  /// 滑块周围颜色
  final Color? overlayColor;

  /// 指示器颜色
  final Color? valueIndicatorColor;

  /// 滑块周围的形状
  final DSSliderComponentShape? overlayShape;

  /// 分割点形状
  final DSSliderTickMarkShape? tickMarkShape;

  /// 滑块形状
  final DSSliderComponentShape? thumbShape;

  /// 轨道的形状
  final DSSliderTrackShape? trackShape;

  /// 指示器形状
  final DSSliderComponentShape? valueIndicatorShape;

  /// 范围滑块分段形状
  final DSRangeSliderTickMarkShape? rangeTickMarkShape;

  /// 范围滑块形状
  final DSRangeSliderThumbShape? rangeThumbShape;

  /// 范围滑块轨道形状
  final DSRangeSliderTrackShape? rangeTrackShape;

  /// 范围滑块指示器形状
  final DSRangeSliderValueIndicatorShape? rangeValueIndicatorShape;

  /// 指示器显示类型
  final DSSliderShowValueIndicator? showValueIndicator;

  /// 指示器文本样式
  final TextStyle? valueIndicatorTextStyle;

  /// 范围滑块间最小间隔
  final double? minThumbSeparation;

  /// 确定交互时选中的滑块，默认选中最近
  final DSSliderRangeThumbSelector? thumbSelector;

  /// 拷贝
  DSSliderThemeData copyWith({
    double? trackHeight,
    Color? activeTrackColor,
    Color? inactiveTrackColor,
    Color? disabledActiveTrackColor,
    Color? disabledInactiveTrackColor,
    Color? activeTickMarkColor,
    Color? inactiveTickMarkColor,
    Color? disabledActiveTickMarkColor,
    Color? disabledInactiveTickMarkColor,
    Color? thumbColor,
    Color? overlappingShapeStrokeColor,
    Color? disabledThumbColor,
    Color? overlayColor,
    Color? valueIndicatorColor,
    DSSliderComponentShape? overlayShape,
    DSSliderTickMarkShape? tickMarkShape,
    DSSliderComponentShape? thumbShape,
    DSSliderTrackShape? trackShape,
    DSSliderComponentShape? valueIndicatorShape,
    DSRangeSliderTickMarkShape? rangeTickMarkShape,
    DSRangeSliderThumbShape? rangeThumbShape,
    DSRangeSliderTrackShape? rangeTrackShape,
    DSRangeSliderValueIndicatorShape? rangeValueIndicatorShape,
    DSSliderShowValueIndicator? showValueIndicator,
    TextStyle? valueIndicatorTextStyle,
    double? minThumbSeparation,
    DSSliderRangeThumbSelector? thumbSelector,
  }) {
    return DSSliderThemeData(
      trackHeight: trackHeight ?? this.trackHeight,
      activeTrackColor: activeTrackColor ?? this.activeTrackColor,
      inactiveTrackColor: inactiveTrackColor ?? this.inactiveTrackColor,
      disabledActiveTrackColor:
          disabledActiveTrackColor ?? this.disabledActiveTrackColor,
      disabledInactiveTrackColor:
          disabledInactiveTrackColor ?? this.disabledInactiveTrackColor,
      activeTickMarkColor: activeTickMarkColor ?? this.activeTickMarkColor,
      inactiveTickMarkColor:
          inactiveTickMarkColor ?? this.inactiveTickMarkColor,
      disabledActiveTickMarkColor:
          disabledActiveTickMarkColor ?? this.disabledActiveTickMarkColor,
      disabledInactiveTickMarkColor:
          disabledInactiveTickMarkColor ?? this.disabledInactiveTickMarkColor,
      thumbColor: thumbColor ?? this.thumbColor,
      overlappingShapeStrokeColor:
          overlappingShapeStrokeColor ?? this.overlappingShapeStrokeColor,
      disabledThumbColor: disabledThumbColor ?? this.disabledThumbColor,
      overlayColor: overlayColor ?? this.overlayColor,
      valueIndicatorColor: valueIndicatorColor ?? this.valueIndicatorColor,
      overlayShape: overlayShape ?? this.overlayShape,
      tickMarkShape: tickMarkShape ?? this.tickMarkShape,
      thumbShape: thumbShape ?? this.thumbShape,
      trackShape: trackShape ?? this.trackShape,
      valueIndicatorShape: valueIndicatorShape ?? this.valueIndicatorShape,
      rangeTickMarkShape: rangeTickMarkShape ?? this.rangeTickMarkShape,
      rangeThumbShape: rangeThumbShape ?? this.rangeThumbShape,
      rangeTrackShape: rangeTrackShape ?? this.rangeTrackShape,
      rangeValueIndicatorShape:
          rangeValueIndicatorShape ?? this.rangeValueIndicatorShape,
      showValueIndicator: showValueIndicator ?? this.showValueIndicator,
      valueIndicatorTextStyle:
          valueIndicatorTextStyle ?? this.valueIndicatorTextStyle,
      minThumbSeparation: minThumbSeparation ?? this.minThumbSeparation,
      thumbSelector: thumbSelector ?? this.thumbSelector,
    );
  }

  /// 合并
  DSSliderThemeData merge(DSSliderThemeData? other) {
    return copyWith(
      trackHeight: other?.trackHeight,
      activeTrackColor: other?.activeTrackColor,
      inactiveTrackColor: other?.inactiveTrackColor,
      disabledActiveTrackColor: other?.disabledActiveTrackColor,
      disabledInactiveTrackColor: other?.disabledInactiveTrackColor,
      activeTickMarkColor: other?.activeTickMarkColor,
      inactiveTickMarkColor: other?.inactiveTickMarkColor,
      disabledActiveTickMarkColor: other?.disabledActiveTickMarkColor,
      disabledInactiveTickMarkColor: other?.disabledInactiveTickMarkColor,
      thumbColor: other?.thumbColor,
      overlappingShapeStrokeColor: other?.overlappingShapeStrokeColor,
      disabledThumbColor: other?.disabledThumbColor,
      overlayColor: other?.overlayColor,
      valueIndicatorColor: other?.valueIndicatorColor,
      overlayShape: other?.overlayShape,
      tickMarkShape: other?.tickMarkShape,
      thumbShape: other?.thumbShape,
      trackShape: other?.trackShape,
      valueIndicatorShape: other?.valueIndicatorShape,
      rangeTickMarkShape: other?.rangeTickMarkShape,
      rangeThumbShape: other?.rangeThumbShape,
      rangeTrackShape: other?.rangeTrackShape,
      rangeValueIndicatorShape: other?.rangeValueIndicatorShape,
      showValueIndicator: other?.showValueIndicator,
      valueIndicatorTextStyle: other?.valueIndicatorTextStyle,
      minThumbSeparation: other?.minThumbSeparation,
      thumbSelector: other?.thumbSelector,
    );
  }

  ///
  static DSSliderThemeData lerp(
      DSSliderThemeData a, DSSliderThemeData b, double t) {
    return DSSliderThemeData(
      trackHeight: ui.lerpDouble(a.trackHeight, b.trackHeight, t),
      activeTrackColor: Color.lerp(a.activeTrackColor, b.activeTrackColor, t),
      inactiveTrackColor:
          Color.lerp(a.inactiveTrackColor, b.inactiveTrackColor, t),
      disabledActiveTrackColor:
          Color.lerp(a.disabledActiveTrackColor, b.disabledActiveTrackColor, t),
      disabledInactiveTrackColor: Color.lerp(
          a.disabledInactiveTrackColor, b.disabledInactiveTrackColor, t),
      activeTickMarkColor:
          Color.lerp(a.activeTickMarkColor, b.activeTickMarkColor, t),
      inactiveTickMarkColor:
          Color.lerp(a.inactiveTickMarkColor, b.inactiveTickMarkColor, t),
      disabledActiveTickMarkColor: Color.lerp(
          a.disabledActiveTickMarkColor, b.disabledActiveTickMarkColor, t),
      disabledInactiveTickMarkColor: Color.lerp(
          a.disabledInactiveTickMarkColor, b.disabledInactiveTickMarkColor, t),
      thumbColor: Color.lerp(a.thumbColor, b.thumbColor, t),
      overlappingShapeStrokeColor: Color.lerp(
          a.overlappingShapeStrokeColor, b.overlappingShapeStrokeColor, t),
      disabledThumbColor:
          Color.lerp(a.disabledThumbColor, b.disabledThumbColor, t),
      overlayColor: Color.lerp(a.overlayColor, b.overlayColor, t),
      valueIndicatorColor:
          Color.lerp(a.valueIndicatorColor, b.valueIndicatorColor, t),
      overlayShape: t < 0.5 ? a.overlayShape : b.overlayShape,
      tickMarkShape: t < 0.5 ? a.tickMarkShape : b.tickMarkShape,
      thumbShape: t < 0.5 ? a.thumbShape : b.thumbShape,
      trackShape: t < 0.5 ? a.trackShape : b.trackShape,
      valueIndicatorShape:
          t < 0.5 ? a.valueIndicatorShape : b.valueIndicatorShape,
      rangeTickMarkShape: t < 0.5 ? a.rangeTickMarkShape : b.rangeTickMarkShape,
      rangeThumbShape: t < 0.5 ? a.rangeThumbShape : b.rangeThumbShape,
      rangeTrackShape: t < 0.5 ? a.rangeTrackShape : b.rangeTrackShape,
      rangeValueIndicatorShape:
          t < 0.5 ? a.rangeValueIndicatorShape : b.rangeValueIndicatorShape,
      showValueIndicator: t < 0.5 ? a.showValueIndicator : b.showValueIndicator,
      valueIndicatorTextStyle: TextStyle.lerp(
          a.valueIndicatorTextStyle, b.valueIndicatorTextStyle, t),
      minThumbSeparation:
          ui.lerpDouble(a.minThumbSeparation, b.minThumbSeparation, t),
      thumbSelector: t < 0.5 ? a.thumbSelector : b.thumbSelector,
    );
  }

  @override
  int get hashCode {
    return hashList(<Object?>[
      trackHeight,
      activeTrackColor,
      inactiveTrackColor,
      disabledActiveTrackColor,
      disabledInactiveTrackColor,
      activeTickMarkColor,
      inactiveTickMarkColor,
      disabledActiveTickMarkColor,
      disabledInactiveTickMarkColor,
      thumbColor,
      overlappingShapeStrokeColor,
      disabledThumbColor,
      overlayColor,
      valueIndicatorColor,
      overlayShape,
      tickMarkShape,
      thumbShape,
      trackShape,
      valueIndicatorShape,
      rangeTickMarkShape,
      rangeThumbShape,
      rangeTrackShape,
      rangeValueIndicatorShape,
      showValueIndicator,
      valueIndicatorTextStyle,
      minThumbSeparation,
      thumbSelector,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is DSSliderThemeData &&
        other.trackHeight == trackHeight &&
        other.activeTrackColor == activeTrackColor &&
        other.inactiveTrackColor == inactiveTrackColor &&
        other.disabledActiveTrackColor == disabledActiveTrackColor &&
        other.disabledInactiveTrackColor == disabledInactiveTrackColor &&
        other.activeTickMarkColor == activeTickMarkColor &&
        other.inactiveTickMarkColor == inactiveTickMarkColor &&
        other.disabledActiveTickMarkColor == disabledActiveTickMarkColor &&
        other.disabledInactiveTickMarkColor == disabledInactiveTickMarkColor &&
        other.thumbColor == thumbColor &&
        other.overlappingShapeStrokeColor == overlappingShapeStrokeColor &&
        other.disabledThumbColor == disabledThumbColor &&
        other.overlayColor == overlayColor &&
        other.valueIndicatorColor == valueIndicatorColor &&
        other.overlayShape == overlayShape &&
        other.tickMarkShape == tickMarkShape &&
        other.thumbShape == thumbShape &&
        other.trackShape == trackShape &&
        other.valueIndicatorShape == valueIndicatorShape &&
        other.rangeTickMarkShape == rangeTickMarkShape &&
        other.rangeThumbShape == rangeThumbShape &&
        other.rangeTrackShape == rangeTrackShape &&
        other.rangeValueIndicatorShape == rangeValueIndicatorShape &&
        other.showValueIndicator == showValueIndicator &&
        other.valueIndicatorTextStyle == valueIndicatorTextStyle &&
        other.minThumbSeparation == minThumbSeparation &&
        other.thumbSelector == thumbSelector;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    const DSSliderThemeData defaultData = DSSliderThemeData();
    properties.add(DoubleProperty('trackHeight', trackHeight,
        defaultValue: defaultData.trackHeight));
    properties.add(ColorProperty('activeTrackColor', activeTrackColor,
        defaultValue: defaultData.activeTrackColor));
    properties.add(ColorProperty('inactiveTrackColor', inactiveTrackColor,
        defaultValue: defaultData.inactiveTrackColor));
    properties.add(ColorProperty(
        'disabledActiveTrackColor', disabledActiveTrackColor,
        defaultValue: defaultData.disabledActiveTrackColor));
    properties.add(ColorProperty(
        'disabledInactiveTrackColor', disabledInactiveTrackColor,
        defaultValue: defaultData.disabledInactiveTrackColor));
    properties.add(ColorProperty('activeTickMarkColor', activeTickMarkColor,
        defaultValue: defaultData.activeTickMarkColor));
    properties.add(ColorProperty('inactiveTickMarkColor', inactiveTickMarkColor,
        defaultValue: defaultData.inactiveTickMarkColor));
    properties.add(ColorProperty(
        'disabledActiveTickMarkColor', disabledActiveTickMarkColor,
        defaultValue: defaultData.disabledActiveTickMarkColor));
    properties.add(ColorProperty(
        'disabledInactiveTickMarkColor', disabledInactiveTickMarkColor,
        defaultValue: defaultData.disabledInactiveTickMarkColor));
    properties.add(ColorProperty('thumbColor', thumbColor,
        defaultValue: defaultData.thumbColor));
    properties.add(ColorProperty(
        'overlappingShapeStrokeColor', overlappingShapeStrokeColor,
        defaultValue: defaultData.overlappingShapeStrokeColor));
    properties.add(ColorProperty('disabledThumbColor', disabledThumbColor,
        defaultValue: defaultData.disabledThumbColor));
    properties.add(ColorProperty('overlayColor', overlayColor,
        defaultValue: defaultData.overlayColor));
    properties.add(ColorProperty('valueIndicatorColor', valueIndicatorColor,
        defaultValue: defaultData.valueIndicatorColor));
    properties.add(DiagnosticsProperty<DSSliderComponentShape>(
        'overlayShape', overlayShape,
        defaultValue: defaultData.overlayShape));
    properties.add(DiagnosticsProperty<DSSliderTickMarkShape>(
        'tickMarkShape', tickMarkShape,
        defaultValue: defaultData.tickMarkShape));
    properties.add(DiagnosticsProperty<DSSliderComponentShape>(
        'thumbShape', thumbShape,
        defaultValue: defaultData.thumbShape));
    properties.add(DiagnosticsProperty<DSSliderTrackShape>(
        'trackShape', trackShape,
        defaultValue: defaultData.trackShape));
    properties.add(DiagnosticsProperty<DSSliderComponentShape>(
        'valueIndicatorShape', valueIndicatorShape,
        defaultValue: defaultData.valueIndicatorShape));
    properties.add(DiagnosticsProperty<DSRangeSliderTickMarkShape>(
        'rangeTickMarkShape', rangeTickMarkShape,
        defaultValue: defaultData.rangeTickMarkShape));
    properties.add(DiagnosticsProperty<DSRangeSliderThumbShape>(
        'rangeThumbShape', rangeThumbShape,
        defaultValue: defaultData.rangeThumbShape));
    properties.add(DiagnosticsProperty<DSRangeSliderTrackShape>(
        'rangeTrackShape', rangeTrackShape,
        defaultValue: defaultData.rangeTrackShape));
    properties.add(DiagnosticsProperty<DSRangeSliderValueIndicatorShape>(
        'rangeValueIndicatorShape', rangeValueIndicatorShape,
        defaultValue: defaultData.rangeValueIndicatorShape));
    properties.add(EnumProperty<DSSliderShowValueIndicator>(
        'showValueIndicator', showValueIndicator,
        defaultValue: defaultData.showValueIndicator));
    properties.add(DiagnosticsProperty<TextStyle>(
        'valueIndicatorTextStyle', valueIndicatorTextStyle,
        defaultValue: defaultData.valueIndicatorTextStyle));
    properties.add(DoubleProperty('minThumbSeparation', minThumbSeparation,
        defaultValue: defaultData.minThumbSeparation));
    properties.add(DiagnosticsProperty<DSSliderRangeThumbSelector>(
        'thumbSelector', thumbSelector,
        defaultValue: defaultData.thumbSelector));
  }
}

/// 滑块主题
class DSSliderTheme extends InheritedTheme {
  /// 构造
  const DSSliderTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSSliderThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        return DSSliderTheme(
          key: key,
          data: DSSliderTheme.of(context).merge(data),
          child: child,
        );
      },
    );
  }

  /// 主题数据
  final DSSliderThemeData data;

  /// 上下文搜索
  static DSSliderThemeData of(BuildContext context) {
    final DSSliderTheme? inheritedTheme =
        context.dependOnInheritedWidgetOfExactType<DSSliderTheme>();
    return inheritedTheme != null
        ? inheritedTheme.data
        : DSTheme.of(context).sliderThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSSliderTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSSliderTheme oldWidget) => data != oldWidget.data;

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
