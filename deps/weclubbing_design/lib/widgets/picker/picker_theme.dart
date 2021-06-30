part of 'picker.dart';

/// 选择器主题数据
@immutable
class DSPickerThemeData with Diagnosticable {
  /// 构造
  const DSPickerThemeData({
    this.pickerBackgroundColor,
    this.pickerToolbarHeight,
    this.pickerTitleFontSize,
    this.pickerActionPadding,
    this.pickerActionFontSize,
    this.pickerConfirmActionColor,
    this.pickerCancelActionColor,
    this.pickerOptionFontSize,
    this.pickerOptionTextColor,
    this.pickerOptionDisabledOpacity,
    this.pickerLoadingIconColor,
    this.pickerLoadingMaskColor,
  });

  /// 亮色
  const DSPickerThemeData.light({
    this.pickerBackgroundColor = const Color(0xFFFFFFFF),
    this.pickerToolbarHeight = 44.0,
    this.pickerTitleFontSize = 18,
    this.pickerActionPadding = 12,
    this.pickerActionFontSize = 14,
    this.pickerConfirmActionColor = const Color(0xFF2E6DFF),
    this.pickerCancelActionColor = const Color(0xFFABB1B8),
    this.pickerOptionFontSize = 18,
    this.pickerOptionTextColor = const Color(0xFF27292B),
    this.pickerOptionDisabledOpacity = 0.3,
    this.pickerLoadingIconColor = const Color(0xFF2E6DFF),
    this.pickerLoadingMaskColor = const Color(0xB3FFFFFF),
  });

  /// 暗色
  const DSPickerThemeData.dark({
    this.pickerBackgroundColor = const Color(0xFFFFFFFF),
    this.pickerToolbarHeight = 44.0,
    this.pickerTitleFontSize = 18,
    this.pickerActionPadding = 12,
    this.pickerActionFontSize = 14,
    this.pickerConfirmActionColor = const Color(0xFF2E6DFF),
    this.pickerCancelActionColor = const Color(0xFFABB1B8),
    this.pickerOptionFontSize = 18,
    this.pickerOptionTextColor = const Color(0xFF27292B),
    this.pickerOptionDisabledOpacity = 0.3,
    this.pickerLoadingIconColor = const Color(0xFF2E6DFF),
    this.pickerLoadingMaskColor = const Color(0xB3FFFFFF),
  });

  ///
  final Color? pickerBackgroundColor;

  ///
  final double? pickerToolbarHeight;

  ///
  final double? pickerTitleFontSize;

  ///
  final double? pickerActionPadding;

  ///
  final double? pickerActionFontSize;

  ///
  final Color? pickerConfirmActionColor;

  ///
  final Color? pickerCancelActionColor;

  ///
  final double? pickerOptionFontSize;

  ///
  final Color? pickerOptionTextColor;

  ///
  final double? pickerOptionDisabledOpacity;

  ///
  final Color? pickerLoadingIconColor;

  ///
  final Color? pickerLoadingMaskColor;

  /// 复制
  DSPickerThemeData copyWith({
    Color? pickerBackgroundColor,
    double? pickerToolbarHeight,
    double? pickerTitleFontSize,
    double? pickerActionPadding,
    double? pickerActionFontSize,
    Color? pickerConfirmActionColor,
    Color? pickerCancelActionColor,
    double? pickerOptionFontSize,
    Color? pickerOptionTextColor,
    double? pickerOptionDisabledOpacity,
    Color? pickerLoadingIconColor,
    Color? pickerLoadingMaskColor,
  }) {
    return DSPickerThemeData(
      pickerBackgroundColor:
          pickerBackgroundColor ?? this.pickerBackgroundColor,
      pickerToolbarHeight: pickerToolbarHeight ?? this.pickerToolbarHeight,
      pickerTitleFontSize: pickerTitleFontSize ?? this.pickerTitleFontSize,
      pickerActionPadding: pickerActionPadding ?? this.pickerActionPadding,
      pickerActionFontSize: pickerActionFontSize ?? this.pickerActionFontSize,
      pickerConfirmActionColor:
          pickerConfirmActionColor ?? this.pickerConfirmActionColor,
      pickerCancelActionColor:
          pickerCancelActionColor ?? this.pickerCancelActionColor,
      pickerOptionFontSize: pickerOptionFontSize ?? this.pickerOptionFontSize,
      pickerOptionTextColor:
          pickerOptionTextColor ?? this.pickerOptionTextColor,
      pickerOptionDisabledOpacity:
          pickerOptionDisabledOpacity ?? this.pickerOptionDisabledOpacity,
      pickerLoadingIconColor:
          pickerLoadingIconColor ?? this.pickerLoadingIconColor,
      pickerLoadingMaskColor:
          pickerLoadingMaskColor ?? this.pickerLoadingMaskColor,
    );
  }

  /// 合并
  DSPickerThemeData merge(DSPickerThemeData? other) {
    return copyWith(
      pickerBackgroundColor: other?.pickerBackgroundColor,
      pickerToolbarHeight: other?.pickerToolbarHeight,
      pickerTitleFontSize: other?.pickerTitleFontSize,
      pickerActionPadding: other?.pickerActionPadding,
      pickerActionFontSize: other?.pickerActionFontSize,
      pickerConfirmActionColor: other?.pickerConfirmActionColor,
      pickerCancelActionColor: other?.pickerCancelActionColor,
      pickerOptionFontSize: other?.pickerOptionFontSize,
      pickerOptionTextColor: other?.pickerOptionTextColor,
      pickerOptionDisabledOpacity: other?.pickerOptionDisabledOpacity,
      pickerLoadingIconColor: other?.pickerLoadingIconColor,
      pickerLoadingMaskColor: other?.pickerLoadingMaskColor,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSPickerThemeData lerp(
      DSPickerThemeData? a, DSPickerThemeData? b, double t) {
    return DSPickerThemeData(
      pickerBackgroundColor:
          Color.lerp(a?.pickerBackgroundColor, b?.pickerBackgroundColor, t),
      pickerToolbarHeight:
          lerpDouble(a?.pickerToolbarHeight, b?.pickerToolbarHeight, t),
      pickerTitleFontSize:
          lerpDouble(a?.pickerTitleFontSize, b?.pickerTitleFontSize, t),
      pickerActionPadding:
          lerpDouble(a?.pickerActionPadding, b?.pickerActionPadding, t),
      pickerActionFontSize:
          lerpDouble(a?.pickerActionFontSize, b?.pickerActionFontSize, t),
      pickerConfirmActionColor: Color.lerp(
          a?.pickerConfirmActionColor, b?.pickerConfirmActionColor, t),
      pickerCancelActionColor:
          Color.lerp(a?.pickerCancelActionColor, b?.pickerCancelActionColor, t),
      pickerOptionFontSize:
          lerpDouble(a?.pickerOptionFontSize, b?.pickerOptionFontSize, t),
      pickerOptionTextColor:
          Color.lerp(a?.pickerOptionTextColor, b?.pickerOptionTextColor, t),
      pickerOptionDisabledOpacity: lerpDouble(
          a?.pickerOptionDisabledOpacity, b?.pickerOptionDisabledOpacity, t),
      pickerLoadingIconColor:
          Color.lerp(a?.pickerLoadingIconColor, b?.pickerLoadingIconColor, t),
      pickerLoadingMaskColor:
          Color.lerp(a?.pickerLoadingMaskColor, b?.pickerLoadingMaskColor, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      pickerBackgroundColor,
      pickerToolbarHeight,
      pickerTitleFontSize,
      pickerActionPadding,
      pickerActionFontSize,
      pickerConfirmActionColor,
      pickerCancelActionColor,
      pickerOptionFontSize,
      pickerOptionTextColor,
      pickerOptionDisabledOpacity,
      pickerLoadingIconColor,
      pickerLoadingMaskColor,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSPickerThemeData &&
        other.pickerBackgroundColor == pickerBackgroundColor &&
        other.pickerToolbarHeight == pickerToolbarHeight &&
        other.pickerTitleFontSize == pickerTitleFontSize &&
        other.pickerActionPadding == pickerActionPadding &&
        other.pickerActionFontSize == pickerActionFontSize &&
        other.pickerConfirmActionColor == pickerConfirmActionColor &&
        other.pickerCancelActionColor == pickerCancelActionColor &&
        other.pickerOptionFontSize == pickerOptionFontSize &&
        other.pickerOptionTextColor == pickerOptionTextColor &&
        other.pickerOptionDisabledOpacity == pickerOptionDisabledOpacity &&
        other.pickerLoadingIconColor == pickerLoadingIconColor &&
        other.pickerLoadingMaskColor == pickerLoadingMaskColor;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Color>(
        'pickerBackgroundColor', pickerBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'pickerToolbarHeight', pickerToolbarHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'pickerTitleFontSize', pickerTitleFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'pickerActionPadding', pickerActionPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'pickerActionFontSize', pickerActionFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'pickerConfirmActionColor', pickerConfirmActionColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'pickerCancelActionColor', pickerCancelActionColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'pickerOptionFontSize', pickerOptionFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'pickerOptionTextColor', pickerOptionTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'pickerOptionDisabledOpacity', pickerOptionDisabledOpacity,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'pickerLoadingIconColor', pickerLoadingIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'pickerLoadingMaskColor', pickerLoadingMaskColor,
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
