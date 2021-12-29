part of 'picker.dart';

/// 选择器主题数据
@immutable
class DSPickerThemeData with Diagnosticable {
  /// 构造
  const DSPickerThemeData({
    this.backgroundColor,
    this.toolbarHeight,
    this.titleTextStyle,
    this.actionPadding,
    this.confirmTextStyle,
    this.cancelTextStyle,
    this.optionTextStyle,
    this.optionDisabledOpacity,
    this.loadingIconColor,
    this.loadingMaskColor,
  });

  /// 亮色
  const DSPickerThemeData.light({
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.toolbarHeight = 48.0,
    this.titleTextStyle = const TextStyle(
      debugLabel: 'DSPickerThemeData.light titleTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: wbTypographyLightColor,
    ),
    this.actionPadding = const EdgeInsets.all(12),
    this.confirmTextStyle = const TextStyle(
      debugLabel: 'DSPickerThemeData.light confirmTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xFF2E6DFF),
    ),
    this.cancelTextStyle = const TextStyle(
      debugLabel: 'DSPickerThemeData.light cancelTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xFFABB1B8),
    ),
    this.optionTextStyle = const TextStyle(
      debugLabel: 'DSPickerThemeData.light optionTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: wbTypographyLightColor,
    ),
    this.optionDisabledOpacity = 0.3,
    this.loadingIconColor = const Color(0xFF2E6DFF),
    this.loadingMaskColor = const Color(0x80FFFFFF),
  });

  /// 暗色
  const DSPickerThemeData.dark({
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.toolbarHeight = 48.0,
    this.titleTextStyle = const TextStyle(
      debugLabel: 'DSPickerThemeData.dark titleTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: wbTypographyDarkColor,
    ),
    this.actionPadding = const EdgeInsets.all(12),
    this.confirmTextStyle = const TextStyle(
      debugLabel: 'DSPickerThemeData.dark confirmTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xFF2E6DFF),
    ),
    this.cancelTextStyle = const TextStyle(
      debugLabel: 'DSPickerThemeData.dark cancelTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xFFABB1B8),
    ),
    this.optionTextStyle = const TextStyle(
      debugLabel: 'DSPickerThemeData.dark optionTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: wbTypographyDarkColor,
    ),
    this.optionDisabledOpacity = 0.3,
    this.loadingIconColor = const Color(0xFF2E6DFF),
    this.loadingMaskColor = const Color(0x80FFFFFF),
  });

  /// 背景颜色
  final Color? backgroundColor;

  /// 操作条高度
  final double? toolbarHeight;

  /// 操作条标题文本样式
  final TextStyle? titleTextStyle;

  /// 操作条操作按钮内边距
  final EdgeInsets? actionPadding;

  /// 操作条确定按钮文本样式
  final TextStyle? confirmTextStyle;

  /// 操作条取消按钮文本样式
  final TextStyle? cancelTextStyle;

  /// 选择器文本样式
  final TextStyle? optionTextStyle;

  /// 选择器禁用透明度
  final double? optionDisabledOpacity;

  /// 加载颜色
  final Color? loadingIconColor;

  /// 加载背景颜色
  final Color? loadingMaskColor;

  /// 复制
  DSPickerThemeData copyWith({
    Color? backgroundColor,
    double? toolbarHeight,
    TextStyle? titleTextStyle,
    EdgeInsets? actionPadding,
    TextStyle? confirmTextStyle,
    TextStyle? cancelTextStyle,
    TextStyle? optionTextStyle,
    double? optionDisabledOpacity,
    Color? loadingIconColor,
    Color? loadingMaskColor,
  }) {
    return DSPickerThemeData(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      toolbarHeight: toolbarHeight ?? this.toolbarHeight,
      titleTextStyle: titleTextStyle ?? this.titleTextStyle,
      actionPadding: actionPadding ?? this.actionPadding,
      confirmTextStyle: confirmTextStyle ?? this.confirmTextStyle,
      cancelTextStyle: cancelTextStyle ?? this.cancelTextStyle,
      optionTextStyle: optionTextStyle ?? this.optionTextStyle,
      optionDisabledOpacity:
          optionDisabledOpacity ?? this.optionDisabledOpacity,
      loadingIconColor: loadingIconColor ?? this.loadingIconColor,
      loadingMaskColor: loadingMaskColor ?? this.loadingMaskColor,
    );
  }

  /// 合并
  DSPickerThemeData merge(DSPickerThemeData? other) {
    return copyWith(
      backgroundColor: other?.backgroundColor,
      toolbarHeight: other?.toolbarHeight,
      titleTextStyle: other?.titleTextStyle,
      actionPadding: other?.actionPadding,
      confirmTextStyle: other?.confirmTextStyle,
      cancelTextStyle: other?.cancelTextStyle,
      optionTextStyle: other?.optionTextStyle,
      optionDisabledOpacity: other?.optionDisabledOpacity,
      loadingIconColor: other?.loadingIconColor,
      loadingMaskColor: other?.loadingMaskColor,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSPickerThemeData lerp(
      DSPickerThemeData? a, DSPickerThemeData? b, double t) {
    return DSPickerThemeData(
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      toolbarHeight: lerpDouble(a?.toolbarHeight, b?.toolbarHeight, t),
      titleTextStyle: TextStyle.lerp(a?.titleTextStyle, b?.titleTextStyle, t),
      actionPadding: EdgeInsets.lerp(a?.actionPadding, b?.actionPadding, t),
      confirmTextStyle:
          TextStyle.lerp(a?.confirmTextStyle, b?.confirmTextStyle, t),
      cancelTextStyle:
          TextStyle.lerp(a?.cancelTextStyle, b?.cancelTextStyle, t),
      optionTextStyle:
          TextStyle.lerp(a?.optionTextStyle, b?.optionTextStyle, t),
      optionDisabledOpacity:
          lerpDouble(a?.optionDisabledOpacity, b?.optionDisabledOpacity, t),
      loadingIconColor: Color.lerp(a?.loadingIconColor, b?.loadingIconColor, t),
      loadingMaskColor: Color.lerp(a?.loadingMaskColor, b?.loadingMaskColor, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      backgroundColor,
      toolbarHeight,
      titleTextStyle,
      actionPadding,
      confirmTextStyle,
      cancelTextStyle,
      optionTextStyle,
      optionDisabledOpacity,
      loadingIconColor,
      loadingMaskColor,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSPickerThemeData &&
        other.backgroundColor == backgroundColor &&
        other.toolbarHeight == toolbarHeight &&
        other.titleTextStyle == titleTextStyle &&
        other.actionPadding == actionPadding &&
        other.confirmTextStyle == confirmTextStyle &&
        other.cancelTextStyle == cancelTextStyle &&
        other.optionTextStyle == optionTextStyle &&
        other.optionDisabledOpacity == optionDisabledOpacity &&
        other.loadingIconColor == loadingIconColor &&
        other.loadingMaskColor == loadingMaskColor;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Color>(
        'backgroundColor', backgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('toolbarHeight', toolbarHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'titleTextStyle', titleTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'actionPadding', actionPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'confirmTextStyle', confirmTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'cancelTextStyle', cancelTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'optionTextStyle', optionTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'optionDisabledOpacity', optionDisabledOpacity,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'loadingIconColor', loadingIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'loadingMaskColor', loadingMaskColor,
        defaultValue: null));
  }
}

/// 选择器主题
class DSPickerTheme extends InheritedTheme {
  /// 构造
  const DSPickerTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSPickerThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSPickerTheme.of(context).merge(data);
        return DSPickerTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSPickerThemeData data;

  /// 上下文主题数据
  static DSPickerThemeData of(BuildContext context) {
    final DSPickerTheme? pickerTheme =
        context.dependOnInheritedWidgetOfExactType<DSPickerTheme>();
    return pickerTheme?.data ?? DSTheme.of(context).pickerThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSPickerTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSPickerTheme oldWidget) => data != oldWidget.data;
}
