part of 'button.dart';

/// 按钮主题数据
@immutable
class DSButtonThemeData with Diagnosticable {
  /// 构造
  const DSButtonThemeData({
    this.buttonLargeSizeHeight,
    this.buttonLargeSizeFontSize,
    this.buttonLargeSizePaddingVertical,
    this.buttonLargeSizePaddingHorizontal,
    this.buttonMediumSizeHeight,
    this.buttonMediumSizeFontSize,
    this.buttonMediumSizePaddingVertical,
    this.buttonMediumSizePaddingHorizontal,
    this.buttonSmallSizeHeight,
    this.buttonSmallSizeFontSize,
    this.buttonSmallSizePaddingVertical,
    this.buttonSmallSizePaddingHorizontal,
    this.buttonNormalTypeBackgroundColor,
    this.buttonNormalTypeHighlightColor,
    this.buttonNormalTypeTextColor,
    this.buttonNormalTypeHighlightTextColor,
    this.buttonPrimaryTypeBackgroundColor,
    this.buttonPrimaryTypeHighlightColor,
    this.buttonPrimaryTypeTextColor,
    this.buttonPrimaryTypeHighlightTextColor,
    this.buttonPlainBackgroundColor,
    this.buttonPlainTextColor,
    this.buttonPlainHighlightTextColor,
    this.buttonDisabledBackgroundColor,
    this.buttonDisabledTextColor,
    this.buttonLoadingSpacer,
  });

  /// 亮色
  const DSButtonThemeData.light({
    this.buttonLargeSizeHeight = 44,
    this.buttonLargeSizeFontSize = 15,
    this.buttonLargeSizePaddingVertical = 12,
    this.buttonLargeSizePaddingHorizontal = 56,
    this.buttonMediumSizeHeight = 28,
    this.buttonMediumSizeFontSize = 12,
    this.buttonMediumSizePaddingVertical = 6,
    this.buttonMediumSizePaddingHorizontal = 16,
    this.buttonSmallSizeHeight = 24,
    this.buttonSmallSizeFontSize = 12,
    this.buttonSmallSizePaddingVertical = 2,
    this.buttonSmallSizePaddingHorizontal = 16,
    this.buttonNormalTypeBackgroundColor = const Color(0xFFF1F2F5),
    this.buttonNormalTypeHighlightColor = const Color(0xFF0651FF),
    this.buttonNormalTypeTextColor = const Color(0xFF27292B),
    this.buttonNormalTypeHighlightTextColor = const Color(0xFFFFFFFF),
    this.buttonPrimaryTypeBackgroundColor = const Color(0xFF2E6DFF),
    this.buttonPrimaryTypeHighlightColor = const Color(0xFF0651FF),
    this.buttonPrimaryTypeTextColor = const Color(0xFFFFFFFF),
    this.buttonPrimaryTypeHighlightTextColor = const Color(0xFFFFFFFF),
    this.buttonPlainBackgroundColor = const Color(0xFFFFFFFF),
    this.buttonPlainTextColor = const Color(0xFF858C96),
    this.buttonPlainHighlightTextColor = const Color(0xFFFFFFFF),
    this.buttonDisabledBackgroundColor = const Color(0xFFF8F8F8),
    this.buttonDisabledTextColor = const Color(0xFF767E89),
    this.buttonLoadingSpacer = 12,
  });

  /// 暗色
  const DSButtonThemeData.dark({
    this.buttonLargeSizeHeight = 44,
    this.buttonLargeSizeFontSize = 15,
    this.buttonLargeSizePaddingVertical = 12,
    this.buttonLargeSizePaddingHorizontal = 56,
    this.buttonMediumSizeHeight = 28,
    this.buttonMediumSizeFontSize = 12,
    this.buttonMediumSizePaddingVertical = 6,
    this.buttonMediumSizePaddingHorizontal = 16,
    this.buttonSmallSizeHeight = 24,
    this.buttonSmallSizeFontSize = 12,
    this.buttonSmallSizePaddingVertical = 2,
    this.buttonSmallSizePaddingHorizontal = 16,
    this.buttonNormalTypeBackgroundColor = const Color(0xFFF1F2F5),
    this.buttonNormalTypeHighlightColor = const Color(0xFF0651FF),
    this.buttonNormalTypeTextColor = const Color(0xFF27292B),
    this.buttonNormalTypeHighlightTextColor = const Color(0xFFFFFFFF),
    this.buttonPrimaryTypeBackgroundColor = const Color(0xFF2E6DFF),
    this.buttonPrimaryTypeHighlightColor = const Color(0xFF0651FF),
    this.buttonPrimaryTypeTextColor = const Color(0xFFFFFFFF),
    this.buttonPrimaryTypeHighlightTextColor = const Color(0xFFFFFFFF),
    this.buttonPlainBackgroundColor = const Color(0xFFFFFFFF),
    this.buttonPlainTextColor = const Color(0xFF858C96),
    this.buttonPlainHighlightTextColor = const Color(0xFFFFFFFF),
    this.buttonDisabledBackgroundColor = const Color(0xFFF8F8F8),
    this.buttonDisabledTextColor = const Color(0xFF767E89),
    this.buttonLoadingSpacer = 12,
  });

  /// 大按钮高
  final double? buttonLargeSizeHeight;

  /// 大按钮字体大小
  final double? buttonLargeSizeFontSize;

  /// 大按钮横向内边距
  final double? buttonLargeSizePaddingVertical;

  /// 大按钮纵向内边距
  final double? buttonLargeSizePaddingHorizontal;

  /// 中按钮高
  final double? buttonMediumSizeHeight;

  /// 中按钮字体大小
  final double? buttonMediumSizeFontSize;

  /// 中按钮横向内边距
  final double? buttonMediumSizePaddingVertical;

  /// 中按钮纵向内边距
  final double? buttonMediumSizePaddingHorizontal;

  /// 小按钮高
  final double? buttonSmallSizeHeight;

  /// 小钮字体大小
  final double? buttonSmallSizeFontSize;

  /// 小按钮横向内边距
  final double? buttonSmallSizePaddingVertical;

  /// 小按钮纵向内边距
  final double? buttonSmallSizePaddingHorizontal;

  /// 默认按钮背景颜色
  final Color? buttonNormalTypeBackgroundColor;

  /// 默认按钮背景高亮颜色
  final Color? buttonNormalTypeHighlightColor;

  /// 默认按钮字体颜色
  final Color? buttonNormalTypeTextColor;

  /// 默认按钮字体高亮颜色
  final Color? buttonNormalTypeHighlightTextColor;

  /// 主要按钮背景颜色
  final Color? buttonPrimaryTypeBackgroundColor;

  /// 主要按钮背景高亮颜色
  final Color? buttonPrimaryTypeHighlightColor;

  /// 主要按钮字体颜色
  final Color? buttonPrimaryTypeTextColor;

  /// 主要按钮字体高亮颜色
  final Color? buttonPrimaryTypeHighlightTextColor;

  /// 镂空按钮背景颜色
  final Color? buttonPlainBackgroundColor;

  /// 镂空按钮字体颜色
  final Color? buttonPlainTextColor;

  /// 镂空按钮字体高亮颜色
  final Color? buttonPlainHighlightTextColor;

  /// 禁用按钮背景颜色
  final Color? buttonDisabledBackgroundColor;

  /// 禁用按钮字体颜色
  final Color? buttonDisabledTextColor;

  /// 加载与文字间距
  final double? buttonLoadingSpacer;

  /// 复制
  DSButtonThemeData copyWith({
    double? buttonLargeSizeHeight,
    double? buttonLargeSizeFontSize,
    double? buttonLargeSizePaddingVertical,
    double? buttonLargeSizePaddingHorizontal,
    double? buttonMediumSizeHeight,
    double? buttonMediumSizeFontSize,
    double? buttonMediumSizePaddingVertical,
    double? buttonMediumSizePaddingHorizontal,
    double? buttonSmallSizeHeight,
    double? buttonSmallSizeFontSize,
    double? buttonSmallSizePaddingVertical,
    double? buttonSmallSizePaddingHorizontal,
    Color? buttonNormalTypeBackgroundColor,
    Color? buttonNormalTypeHighlightColor,
    Color? buttonNormalTypeTextColor,
    Color? buttonNormalTypeHighlightTextColor,
    Color? buttonPrimaryTypeBackgroundColor,
    Color? buttonPrimaryTypeHighlightColor,
    Color? buttonPrimaryTypeTextColor,
    Color? buttonPrimaryTypeHighlightTextColor,
    Color? buttonPlainBackgroundColor,
    Color? buttonPlainTextColor,
    Color? buttonPlainHighlightTextColor,
    Color? buttonDisabledBackgroundColor,
    Color? buttonDisabledTextColor,
    double? buttonLoadingSpacer,
  }) {
    return DSButtonThemeData(
      buttonLargeSizeHeight:
          buttonLargeSizeHeight ?? this.buttonLargeSizeHeight,
      buttonLargeSizeFontSize:
          buttonLargeSizeFontSize ?? this.buttonLargeSizeFontSize,
      buttonLargeSizePaddingVertical:
          buttonLargeSizePaddingVertical ?? this.buttonLargeSizePaddingVertical,
      buttonLargeSizePaddingHorizontal: buttonLargeSizePaddingHorizontal ??
          this.buttonLargeSizePaddingHorizontal,
      buttonMediumSizeHeight:
          buttonMediumSizeHeight ?? this.buttonMediumSizeHeight,
      buttonMediumSizeFontSize:
          buttonMediumSizeFontSize ?? this.buttonMediumSizeFontSize,
      buttonMediumSizePaddingVertical: buttonMediumSizePaddingVertical ??
          this.buttonMediumSizePaddingVertical,
      buttonMediumSizePaddingHorizontal: buttonMediumSizePaddingHorizontal ??
          this.buttonMediumSizePaddingHorizontal,
      buttonSmallSizeHeight:
          buttonSmallSizeHeight ?? this.buttonSmallSizeHeight,
      buttonSmallSizeFontSize:
          buttonSmallSizeFontSize ?? this.buttonSmallSizeFontSize,
      buttonSmallSizePaddingVertical:
          buttonSmallSizePaddingVertical ?? this.buttonSmallSizePaddingVertical,
      buttonSmallSizePaddingHorizontal: buttonSmallSizePaddingHorizontal ??
          this.buttonSmallSizePaddingHorizontal,
      buttonNormalTypeBackgroundColor: buttonNormalTypeBackgroundColor ??
          this.buttonNormalTypeBackgroundColor,
      buttonNormalTypeHighlightColor:
          buttonNormalTypeHighlightColor ?? this.buttonNormalTypeHighlightColor,
      buttonNormalTypeTextColor:
          buttonNormalTypeTextColor ?? this.buttonNormalTypeTextColor,
      buttonNormalTypeHighlightTextColor: buttonNormalTypeHighlightTextColor ??
          this.buttonNormalTypeHighlightTextColor,
      buttonPrimaryTypeBackgroundColor: buttonPrimaryTypeBackgroundColor ??
          this.buttonPrimaryTypeBackgroundColor,
      buttonPrimaryTypeHighlightColor: buttonPrimaryTypeHighlightColor ??
          this.buttonPrimaryTypeHighlightColor,
      buttonPrimaryTypeTextColor:
          buttonPrimaryTypeTextColor ?? this.buttonPrimaryTypeTextColor,
      buttonPrimaryTypeHighlightTextColor:
          buttonPrimaryTypeHighlightTextColor ??
              this.buttonPrimaryTypeHighlightTextColor,
      buttonPlainBackgroundColor:
          buttonPlainBackgroundColor ?? this.buttonPlainBackgroundColor,
      buttonPlainTextColor: buttonPlainTextColor ?? this.buttonPlainTextColor,
      buttonPlainHighlightTextColor:
          buttonPlainHighlightTextColor ?? this.buttonPlainHighlightTextColor,
      buttonDisabledBackgroundColor:
          buttonDisabledBackgroundColor ?? this.buttonDisabledBackgroundColor,
      buttonDisabledTextColor:
          buttonDisabledTextColor ?? this.buttonDisabledTextColor,
      buttonLoadingSpacer: buttonLoadingSpacer ?? this.buttonLoadingSpacer,
    );
  }

  /// 合并
  DSButtonThemeData merge(DSButtonThemeData? other) {
    return copyWith(
      buttonLargeSizeHeight: other?.buttonLargeSizeHeight,
      buttonLargeSizeFontSize: other?.buttonLargeSizeFontSize,
      buttonLargeSizePaddingVertical: other?.buttonLargeSizePaddingVertical,
      buttonLargeSizePaddingHorizontal: other?.buttonLargeSizePaddingHorizontal,
      buttonMediumSizeHeight: other?.buttonMediumSizeHeight,
      buttonMediumSizeFontSize: other?.buttonMediumSizeFontSize,
      buttonMediumSizePaddingVertical: other?.buttonMediumSizePaddingVertical,
      buttonMediumSizePaddingHorizontal:
          other?.buttonMediumSizePaddingHorizontal,
      buttonSmallSizeHeight: other?.buttonSmallSizeHeight,
      buttonSmallSizeFontSize: other?.buttonSmallSizeFontSize,
      buttonSmallSizePaddingVertical: other?.buttonSmallSizePaddingVertical,
      buttonSmallSizePaddingHorizontal: other?.buttonSmallSizePaddingHorizontal,
      buttonNormalTypeBackgroundColor: other?.buttonNormalTypeBackgroundColor,
      buttonNormalTypeHighlightColor: other?.buttonNormalTypeHighlightColor,
      buttonNormalTypeTextColor: other?.buttonNormalTypeTextColor,
      buttonNormalTypeHighlightTextColor:
          other?.buttonNormalTypeHighlightTextColor,
      buttonPrimaryTypeBackgroundColor: other?.buttonPrimaryTypeBackgroundColor,
      buttonPrimaryTypeHighlightColor: other?.buttonPrimaryTypeHighlightColor,
      buttonPrimaryTypeTextColor: other?.buttonPrimaryTypeTextColor,
      buttonPrimaryTypeHighlightTextColor:
          other?.buttonPrimaryTypeHighlightTextColor,
      buttonPlainBackgroundColor: other?.buttonPlainBackgroundColor,
      buttonPlainTextColor: other?.buttonPlainTextColor,
      buttonPlainHighlightTextColor: other?.buttonPlainHighlightTextColor,
      buttonDisabledBackgroundColor: other?.buttonDisabledBackgroundColor,
      buttonDisabledTextColor: other?.buttonDisabledTextColor,
      buttonLoadingSpacer: other?.buttonLoadingSpacer,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSButtonThemeData lerp(
      DSButtonThemeData? a, DSButtonThemeData? b, double t) {
    return DSButtonThemeData(
      buttonLargeSizeHeight:
          lerpDouble(a?.buttonLargeSizeHeight, b?.buttonLargeSizeHeight, t),
      buttonLargeSizeFontSize:
          lerpDouble(a?.buttonLargeSizeFontSize, b?.buttonLargeSizeFontSize, t),
      buttonLargeSizePaddingVertical: lerpDouble(
          a?.buttonLargeSizePaddingVertical,
          b?.buttonLargeSizePaddingVertical,
          t),
      buttonLargeSizePaddingHorizontal: lerpDouble(
          a?.buttonLargeSizePaddingHorizontal,
          b?.buttonLargeSizePaddingHorizontal,
          t),
      buttonMediumSizeHeight:
          lerpDouble(a?.buttonMediumSizeHeight, b?.buttonMediumSizeHeight, t),
      buttonMediumSizeFontSize: lerpDouble(
          a?.buttonMediumSizeFontSize, b?.buttonMediumSizeFontSize, t),
      buttonMediumSizePaddingVertical: lerpDouble(
          a?.buttonMediumSizePaddingVertical,
          b?.buttonMediumSizePaddingVertical,
          t),
      buttonMediumSizePaddingHorizontal: lerpDouble(
          a?.buttonMediumSizePaddingHorizontal,
          b?.buttonMediumSizePaddingHorizontal,
          t),
      buttonSmallSizeHeight:
          lerpDouble(a?.buttonSmallSizeHeight, b?.buttonSmallSizeHeight, t),
      buttonSmallSizeFontSize:
          lerpDouble(a?.buttonSmallSizeFontSize, b?.buttonSmallSizeFontSize, t),
      buttonSmallSizePaddingVertical: lerpDouble(
          a?.buttonSmallSizePaddingVertical,
          b?.buttonSmallSizePaddingVertical,
          t),
      buttonSmallSizePaddingHorizontal: lerpDouble(
          a?.buttonSmallSizePaddingHorizontal,
          b?.buttonSmallSizePaddingHorizontal,
          t),
      buttonNormalTypeBackgroundColor: Color.lerp(
          a?.buttonNormalTypeBackgroundColor,
          b?.buttonNormalTypeBackgroundColor,
          t),
      buttonNormalTypeHighlightColor: Color.lerp(
          a?.buttonNormalTypeHighlightColor,
          b?.buttonNormalTypeHighlightColor,
          t),
      buttonNormalTypeTextColor: Color.lerp(
          a?.buttonNormalTypeTextColor, b?.buttonNormalTypeTextColor, t),
      buttonNormalTypeHighlightTextColor: Color.lerp(
          a?.buttonNormalTypeHighlightTextColor,
          b?.buttonNormalTypeHighlightTextColor,
          t),
      buttonPrimaryTypeBackgroundColor: Color.lerp(
          a?.buttonPrimaryTypeBackgroundColor,
          b?.buttonPrimaryTypeBackgroundColor,
          t),
      buttonPrimaryTypeHighlightColor: Color.lerp(
          a?.buttonPrimaryTypeHighlightColor,
          b?.buttonPrimaryTypeHighlightColor,
          t),
      buttonPrimaryTypeTextColor: Color.lerp(
          a?.buttonPrimaryTypeTextColor, b?.buttonPrimaryTypeTextColor, t),
      buttonPrimaryTypeHighlightTextColor: Color.lerp(
          a?.buttonPrimaryTypeHighlightTextColor,
          b?.buttonPrimaryTypeHighlightTextColor,
          t),
      buttonPlainBackgroundColor: Color.lerp(
          a?.buttonPlainBackgroundColor, b?.buttonPlainBackgroundColor, t),
      buttonPlainTextColor:
          Color.lerp(a?.buttonPlainTextColor, b?.buttonPlainTextColor, t),
      buttonPlainHighlightTextColor: Color.lerp(
          a?.buttonPlainHighlightTextColor,
          b?.buttonPlainHighlightTextColor,
          t),
      buttonDisabledBackgroundColor: Color.lerp(
          a?.buttonDisabledBackgroundColor,
          b?.buttonDisabledBackgroundColor,
          t),
      buttonDisabledTextColor:
          Color.lerp(a?.buttonDisabledTextColor, b?.buttonDisabledTextColor, t),
      buttonLoadingSpacer:
          lerpDouble(a?.buttonLoadingSpacer, b?.buttonLoadingSpacer, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      buttonLargeSizeHeight,
      buttonLargeSizeFontSize,
      buttonLargeSizePaddingVertical,
      buttonLargeSizePaddingHorizontal,
      buttonMediumSizeHeight,
      buttonMediumSizeFontSize,
      buttonMediumSizePaddingVertical,
      buttonMediumSizePaddingHorizontal,
      buttonSmallSizeHeight,
      buttonSmallSizeFontSize,
      buttonSmallSizePaddingVertical,
      buttonSmallSizePaddingHorizontal,
      buttonNormalTypeBackgroundColor,
      buttonNormalTypeHighlightColor,
      buttonNormalTypeTextColor,
      buttonNormalTypeHighlightTextColor,
      buttonPrimaryTypeBackgroundColor,
      buttonPrimaryTypeHighlightColor,
      buttonPrimaryTypeTextColor,
      buttonPrimaryTypeHighlightTextColor,
      buttonPlainBackgroundColor,
      buttonPlainTextColor,
      buttonPlainHighlightTextColor,
      buttonDisabledBackgroundColor,
      buttonDisabledTextColor,
      buttonLoadingSpacer,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSButtonThemeData &&
        other.buttonLargeSizeHeight == buttonLargeSizeHeight &&
        other.buttonLargeSizeFontSize == buttonLargeSizeFontSize &&
        other.buttonLargeSizePaddingVertical ==
            buttonLargeSizePaddingVertical &&
        other.buttonLargeSizePaddingHorizontal ==
            buttonLargeSizePaddingHorizontal &&
        other.buttonMediumSizeHeight == buttonMediumSizeHeight &&
        other.buttonMediumSizeFontSize == buttonMediumSizeFontSize &&
        other.buttonMediumSizePaddingVertical ==
            buttonMediumSizePaddingVertical &&
        other.buttonMediumSizePaddingHorizontal ==
            buttonMediumSizePaddingHorizontal &&
        other.buttonSmallSizeHeight == buttonSmallSizeHeight &&
        other.buttonSmallSizeFontSize == buttonSmallSizeFontSize &&
        other.buttonSmallSizePaddingVertical ==
            buttonSmallSizePaddingVertical &&
        other.buttonSmallSizePaddingHorizontal ==
            buttonSmallSizePaddingHorizontal &&
        other.buttonNormalTypeBackgroundColor ==
            buttonNormalTypeBackgroundColor &&
        other.buttonNormalTypeHighlightColor ==
            buttonNormalTypeHighlightColor &&
        other.buttonNormalTypeTextColor == buttonNormalTypeTextColor &&
        other.buttonNormalTypeHighlightTextColor ==
            buttonNormalTypeHighlightTextColor &&
        other.buttonPrimaryTypeBackgroundColor ==
            buttonPrimaryTypeBackgroundColor &&
        other.buttonPrimaryTypeHighlightColor ==
            buttonPrimaryTypeHighlightColor &&
        other.buttonPrimaryTypeTextColor == buttonPrimaryTypeTextColor &&
        other.buttonPrimaryTypeHighlightTextColor ==
            buttonPrimaryTypeHighlightTextColor &&
        other.buttonPlainBackgroundColor == buttonPlainBackgroundColor &&
        other.buttonPlainTextColor == buttonPlainTextColor &&
        other.buttonPlainHighlightTextColor == buttonPlainHighlightTextColor &&
        other.buttonDisabledBackgroundColor == buttonDisabledBackgroundColor &&
        other.buttonDisabledTextColor == buttonDisabledTextColor &&
        other.buttonLoadingSpacer == buttonLoadingSpacer;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>(
        'buttonLargeSizeHeight', buttonLargeSizeHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'buttonLargeSizeFontSize', buttonLargeSizeFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'buttonLargeSizePaddingVertical', buttonLargeSizePaddingVertical,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'buttonLargeSizePaddingHorizontal', buttonLargeSizePaddingHorizontal,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'buttonMediumSizeHeight', buttonMediumSizeHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'buttonMediumSizeFontSize', buttonMediumSizeFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'buttonMediumSizePaddingVertical', buttonMediumSizePaddingVertical,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'buttonMediumSizePaddingHorizontal', buttonMediumSizePaddingHorizontal,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'buttonSmallSizeHeight', buttonSmallSizeHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'buttonSmallSizeFontSize', buttonSmallSizeFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'buttonSmallSizePaddingVertical', buttonSmallSizePaddingVertical,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'buttonSmallSizePaddingHorizontal', buttonSmallSizePaddingHorizontal,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonNormalTypeBackgroundColor', buttonNormalTypeBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonNormalTypeHighlightColor', buttonNormalTypeHighlightColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonNormalTypeTextColor', buttonNormalTypeTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonNormalTypeHighlightTextColor',
        buttonNormalTypeHighlightTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonPrimaryTypeBackgroundColor', buttonPrimaryTypeBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonPrimaryTypeHighlightColor', buttonPrimaryTypeHighlightColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonPrimaryTypeTextColor', buttonPrimaryTypeTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonPrimaryTypeHighlightTextColor',
        buttonPrimaryTypeHighlightTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonPlainBackgroundColor', buttonPlainBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonPlainTextColor', buttonPlainTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonPlainHighlightTextColor', buttonPlainHighlightTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonDisabledBackgroundColor', buttonDisabledBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonDisabledTextColor', buttonDisabledTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'buttonLoadingSpacer', buttonLoadingSpacer,
        defaultValue: null));
  }
}

/// 按钮主题
class DSButtonTheme extends InheritedTheme {
  /// 构造
  const DSButtonTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSButtonThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSButtonTheme.of(context).merge(data);
        return DSButtonTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSButtonThemeData data;

  /// 上下文主题数据
  static DSButtonThemeData of(BuildContext context) {
    final DSButtonTheme? buttonTheme =
        context.dependOnInheritedWidgetOfExactType<DSButtonTheme>();
    return buttonTheme?.data ?? DSTheme.of(context).buttonThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSButtonTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSButtonTheme oldWidget) => data != oldWidget.data;
}
