part of 'button.dart';

/// 按钮主题数据
@immutable
class DSButtonThemeData with Diagnosticable {
  /// 构造
  const DSButtonThemeData({
    this.largeSizeHeight,
    this.largeSizeTextStyle,
    this.largeSizePadding,
    this.mediumSizeHeight,
    this.mediumSizeTextStyle,
    this.mediumSizePadding,
    this.smallSizeHeight,
    this.smallSizeTextStyle,
    this.smallSizePadding,
    this.normalTypeBackgroundColor,
    this.normalTypeHighlightColor,
    this.normalTypeTextColor,
    this.normalTypeHighlightTextColor,
    this.primaryTypeBackgroundColor,
    this.primaryTypeHighlightColor,
    this.primaryTypeTextColor,
    this.primaryTypeHighlightTextColor,
    this.plainBackgroundColor,
    this.plainTextColor,
    this.plainHighlightTextColor,
    this.disabledBackgroundColor,
    this.disabledTextColor,
    this.loadingPadding,
  });

  /// 亮色
  const DSButtonThemeData.light({
    this.largeSizeHeight = 44,
    this.largeSizeTextStyle = const TextStyle(
      debugLabel: 'DSButtonThemeData.light largeSizeTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w500,
    ),
    this.largeSizePadding = const EdgeInsets.symmetric(
      vertical: 12,
      horizontal: 56,
    ),
    this.mediumSizeHeight = 28,
    this.mediumSizeTextStyle = const TextStyle(
      debugLabel: 'DSButtonThemeData.light mediumSizeTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 12,
      fontWeight: FontWeight.w500,
    ),
    this.mediumSizePadding = const EdgeInsets.symmetric(
      vertical: 6,
      horizontal: 16,
    ),
    this.smallSizeHeight = 24,
    this.smallSizeTextStyle = const TextStyle(
      debugLabel: 'DSButtonThemeData.light smallSizeTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 12,
      fontWeight: FontWeight.w500,
    ),
    this.smallSizePadding = const EdgeInsets.symmetric(
      vertical: 2,
      horizontal: 16,
    ),
    this.normalTypeBackgroundColor = const Color(0xFFF1F2F5),
    this.normalTypeHighlightColor = const Color(0xFF0651FF),
    this.normalTypeTextColor = const Color(0xFF27292B),
    this.normalTypeHighlightTextColor = const Color(0xFFFFFFFF),
    this.primaryTypeBackgroundColor = const Color(0xFF2E6DFF),
    this.primaryTypeHighlightColor = const Color(0xFF0651FF),
    this.primaryTypeTextColor = const Color(0xFFFFFFFF),
    this.primaryTypeHighlightTextColor = const Color(0xFFFFFFFF),
    this.plainBackgroundColor = const Color(0xFFFFFFFF),
    this.plainTextColor = const Color(0xFF858C96),
    this.plainHighlightTextColor = const Color(0xFFFFFFFF),
    this.disabledBackgroundColor = const Color(0xFFF8F8F8),
    this.disabledTextColor = const Color(0xFF767E89),
    this.loadingPadding = const EdgeInsets.only(left: 8),
  });

  /// 暗色
  const DSButtonThemeData.dark({
    this.largeSizeHeight = 44,
    this.largeSizeTextStyle = const TextStyle(
      debugLabel: 'DSButtonThemeData.dark largeSizeTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w500,
    ),
    this.largeSizePadding = const EdgeInsets.symmetric(
      vertical: 12,
      horizontal: 56,
    ),
    this.mediumSizeHeight = 28,
    this.mediumSizeTextStyle = const TextStyle(
      debugLabel: 'DSButtonThemeData.dark mediumSizeTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 12,
      fontWeight: FontWeight.w500,
    ),
    this.mediumSizePadding = const EdgeInsets.symmetric(
      vertical: 6,
      horizontal: 16,
    ),
    this.smallSizeHeight = 24,
    this.smallSizeTextStyle = const TextStyle(
      debugLabel: 'DSButtonThemeData.dark v',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 12,
      fontWeight: FontWeight.w500,
    ),
    this.smallSizePadding = const EdgeInsets.symmetric(
      vertical: 2,
      horizontal: 16,
    ),
    this.normalTypeBackgroundColor = const Color(0xFFF1F2F5),
    this.normalTypeHighlightColor = const Color(0xFF0651FF),
    this.normalTypeTextColor = const Color(0xFF27292B),
    this.normalTypeHighlightTextColor = const Color(0xFFFFFFFF),
    this.primaryTypeBackgroundColor = const Color(0xFF2E6DFF),
    this.primaryTypeHighlightColor = const Color(0xFF0651FF),
    this.primaryTypeTextColor = const Color(0xFFFFFFFF),
    this.primaryTypeHighlightTextColor = const Color(0xFFFFFFFF),
    this.plainBackgroundColor = const Color(0xFFFFFFFF),
    this.plainTextColor = const Color(0xFF858C96),
    this.plainHighlightTextColor = const Color(0xFFFFFFFF),
    this.disabledBackgroundColor = const Color(0xFFF8F8F8),
    this.disabledTextColor = const Color(0xFF767E89),
    this.loadingPadding = const EdgeInsets.only(left: 8),
  });

  /// 大按钮高
  final double? largeSizeHeight;

  /// 大按钮文本样式
  final TextStyle? largeSizeTextStyle;

  /// 大按钮内边距
  final EdgeInsets? largeSizePadding;

  /// 中按钮高
  final double? mediumSizeHeight;

  /// 中按钮文本样式
  final TextStyle? mediumSizeTextStyle;

  /// 中按钮内边距
  final EdgeInsets? mediumSizePadding;

  /// 小按钮高
  final double? smallSizeHeight;

  /// 小钮文本样式
  final TextStyle? smallSizeTextStyle;

  /// 小按钮内边距
  final EdgeInsets? smallSizePadding;

  /// 默认按钮背景颜色
  final Color? normalTypeBackgroundColor;

  /// 默认按钮背景高亮颜色
  final Color? normalTypeHighlightColor;

  /// 默认按钮字体颜色
  final Color? normalTypeTextColor;

  /// 默认按钮字体高亮颜色
  final Color? normalTypeHighlightTextColor;

  /// 主要按钮背景颜色
  final Color? primaryTypeBackgroundColor;

  /// 主要按钮背景高亮颜色
  final Color? primaryTypeHighlightColor;

  /// 主要按钮字体颜色
  final Color? primaryTypeTextColor;

  /// 主要按钮字体高亮颜色
  final Color? primaryTypeHighlightTextColor;

  /// 镂空按钮背景颜色
  final Color? plainBackgroundColor;

  /// 镂空按钮字体颜色
  final Color? plainTextColor;

  /// 镂空按钮字体高亮颜色
  final Color? plainHighlightTextColor;

  /// 禁用按钮背景颜色
  final Color? disabledBackgroundColor;

  /// 禁用按钮字体颜色
  final Color? disabledTextColor;

  /// 加载与文字间距
  final EdgeInsets? loadingPadding;

  /// 复制
  DSButtonThemeData copyWith({
    double? largeSizeHeight,
    TextStyle? largeSizeTextStyle,
    EdgeInsets? largeSizePadding,
    double? mediumSizeHeight,
    TextStyle? mediumSizeTextStyle,
    EdgeInsets? mediumSizePadding,
    double? smallSizeHeight,
    TextStyle? smallSizeTextStyle,
    EdgeInsets? smallSizePadding,
    Color? normalTypeBackgroundColor,
    Color? normalTypeHighlightColor,
    Color? normalTypeTextColor,
    Color? normalTypeHighlightTextColor,
    Color? primaryTypeBackgroundColor,
    Color? primaryTypeHighlightColor,
    Color? primaryTypeTextColor,
    Color? primaryTypeHighlightTextColor,
    Color? plainBackgroundColor,
    Color? plainTextColor,
    Color? plainHighlightTextColor,
    Color? disabledBackgroundColor,
    Color? disabledTextColor,
    EdgeInsets? loadingPadding,
  }) {
    return DSButtonThemeData(
      largeSizeHeight: largeSizeHeight ?? this.largeSizeHeight,
      largeSizeTextStyle: largeSizeTextStyle ?? this.largeSizeTextStyle,
      largeSizePadding: largeSizePadding ?? this.largeSizePadding,
      mediumSizeHeight: mediumSizeHeight ?? this.mediumSizeHeight,
      mediumSizeTextStyle: mediumSizeTextStyle ?? this.mediumSizeTextStyle,
      mediumSizePadding: mediumSizePadding ?? this.mediumSizePadding,
      smallSizeHeight: smallSizeHeight ?? this.smallSizeHeight,
      smallSizeTextStyle: smallSizeTextStyle ?? this.smallSizeTextStyle,
      smallSizePadding: smallSizePadding ?? this.smallSizePadding,
      normalTypeBackgroundColor:
          normalTypeBackgroundColor ?? this.normalTypeBackgroundColor,
      normalTypeHighlightColor:
          normalTypeHighlightColor ?? this.normalTypeHighlightColor,
      normalTypeTextColor: normalTypeTextColor ?? this.normalTypeTextColor,
      normalTypeHighlightTextColor:
          normalTypeHighlightTextColor ?? this.normalTypeHighlightTextColor,
      primaryTypeBackgroundColor:
          primaryTypeBackgroundColor ?? this.primaryTypeBackgroundColor,
      primaryTypeHighlightColor:
          primaryTypeHighlightColor ?? this.primaryTypeHighlightColor,
      primaryTypeTextColor: primaryTypeTextColor ?? this.primaryTypeTextColor,
      primaryTypeHighlightTextColor:
          primaryTypeHighlightTextColor ?? this.primaryTypeHighlightTextColor,
      plainBackgroundColor: plainBackgroundColor ?? this.plainBackgroundColor,
      plainTextColor: plainTextColor ?? this.plainTextColor,
      plainHighlightTextColor:
          plainHighlightTextColor ?? this.plainHighlightTextColor,
      disabledBackgroundColor:
          disabledBackgroundColor ?? this.disabledBackgroundColor,
      disabledTextColor: disabledTextColor ?? this.disabledTextColor,
      loadingPadding: loadingPadding ?? this.loadingPadding,
    );
  }

  /// 合并
  DSButtonThemeData merge(DSButtonThemeData? other) {
    return copyWith(
      largeSizeHeight: other?.largeSizeHeight,
      largeSizeTextStyle: other?.largeSizeTextStyle,
      largeSizePadding: other?.largeSizePadding,
      mediumSizeHeight: other?.mediumSizeHeight,
      mediumSizeTextStyle: other?.mediumSizeTextStyle,
      mediumSizePadding: other?.mediumSizePadding,
      smallSizeHeight: other?.smallSizeHeight,
      smallSizeTextStyle: other?.smallSizeTextStyle,
      smallSizePadding: other?.smallSizePadding,
      normalTypeBackgroundColor: other?.normalTypeBackgroundColor,
      normalTypeHighlightColor: other?.normalTypeHighlightColor,
      normalTypeTextColor: other?.normalTypeTextColor,
      normalTypeHighlightTextColor: other?.normalTypeHighlightTextColor,
      primaryTypeBackgroundColor: other?.primaryTypeBackgroundColor,
      primaryTypeHighlightColor: other?.primaryTypeHighlightColor,
      primaryTypeTextColor: other?.primaryTypeTextColor,
      primaryTypeHighlightTextColor: other?.primaryTypeHighlightTextColor,
      plainBackgroundColor: other?.plainBackgroundColor,
      plainTextColor: other?.plainTextColor,
      plainHighlightTextColor: other?.plainHighlightTextColor,
      disabledBackgroundColor: other?.disabledBackgroundColor,
      disabledTextColor: other?.disabledTextColor,
      loadingPadding: other?.loadingPadding,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSButtonThemeData lerp(
      DSButtonThemeData? a, DSButtonThemeData? b, double t) {
    return DSButtonThemeData(
      largeSizeHeight: lerpDouble(a?.largeSizeHeight, b?.largeSizeHeight, t),
      largeSizeTextStyle:
          TextStyle.lerp(a?.largeSizeTextStyle, b?.largeSizeTextStyle, t),
      largeSizePadding:
          EdgeInsets.lerp(a?.largeSizePadding, b?.largeSizePadding, t),
      mediumSizeHeight: lerpDouble(a?.mediumSizeHeight, b?.mediumSizeHeight, t),
      mediumSizeTextStyle:
          TextStyle.lerp(a?.mediumSizeTextStyle, b?.mediumSizeTextStyle, t),
      mediumSizePadding:
          EdgeInsets.lerp(a?.mediumSizePadding, b?.mediumSizePadding, t),
      smallSizeHeight: lerpDouble(a?.smallSizeHeight, b?.smallSizeHeight, t),
      smallSizeTextStyle:
          TextStyle.lerp(a?.smallSizeTextStyle, b?.smallSizeTextStyle, t),
      smallSizePadding:
          EdgeInsets.lerp(a?.smallSizePadding, b?.smallSizePadding, t),
      normalTypeBackgroundColor: Color.lerp(
          a?.normalTypeBackgroundColor, b?.normalTypeBackgroundColor, t),
      normalTypeHighlightColor: Color.lerp(
          a?.normalTypeHighlightColor, b?.normalTypeHighlightColor, t),
      normalTypeTextColor:
          Color.lerp(a?.normalTypeTextColor, b?.normalTypeTextColor, t),
      normalTypeHighlightTextColor: Color.lerp(
          a?.normalTypeHighlightTextColor, b?.normalTypeHighlightTextColor, t),
      primaryTypeBackgroundColor: Color.lerp(
          a?.primaryTypeBackgroundColor, b?.primaryTypeBackgroundColor, t),
      primaryTypeHighlightColor: Color.lerp(
          a?.primaryTypeHighlightColor, b?.primaryTypeHighlightColor, t),
      primaryTypeTextColor:
          Color.lerp(a?.primaryTypeTextColor, b?.primaryTypeTextColor, t),
      primaryTypeHighlightTextColor: Color.lerp(
          a?.primaryTypeHighlightTextColor,
          b?.primaryTypeHighlightTextColor,
          t),
      plainBackgroundColor:
          Color.lerp(a?.plainBackgroundColor, b?.plainBackgroundColor, t),
      plainTextColor: Color.lerp(a?.plainTextColor, b?.plainTextColor, t),
      plainHighlightTextColor:
          Color.lerp(a?.plainHighlightTextColor, b?.plainHighlightTextColor, t),
      disabledBackgroundColor:
          Color.lerp(a?.disabledBackgroundColor, b?.disabledBackgroundColor, t),
      disabledTextColor:
          Color.lerp(a?.disabledTextColor, b?.disabledTextColor, t),
      loadingPadding: EdgeInsets.lerp(a?.loadingPadding, b?.loadingPadding, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      largeSizeHeight,
      largeSizeTextStyle,
      largeSizePadding,
      mediumSizeHeight,
      mediumSizeTextStyle,
      mediumSizePadding,
      smallSizeHeight,
      smallSizeTextStyle,
      smallSizePadding,
      normalTypeBackgroundColor,
      normalTypeHighlightColor,
      normalTypeTextColor,
      normalTypeHighlightTextColor,
      primaryTypeBackgroundColor,
      primaryTypeHighlightColor,
      primaryTypeTextColor,
      primaryTypeHighlightTextColor,
      plainBackgroundColor,
      plainTextColor,
      plainHighlightTextColor,
      disabledBackgroundColor,
      disabledTextColor,
      loadingPadding,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSButtonThemeData &&
        other.largeSizeHeight == largeSizeHeight &&
        other.largeSizeTextStyle == largeSizeTextStyle &&
        other.largeSizePadding == largeSizePadding &&
        other.mediumSizeHeight == mediumSizeHeight &&
        other.mediumSizeTextStyle == mediumSizeTextStyle &&
        other.mediumSizePadding == mediumSizePadding &&
        other.smallSizeHeight == smallSizeHeight &&
        other.smallSizeTextStyle == smallSizeTextStyle &&
        other.smallSizePadding == smallSizePadding &&
        other.normalTypeBackgroundColor == normalTypeBackgroundColor &&
        other.normalTypeHighlightColor == normalTypeHighlightColor &&
        other.normalTypeTextColor == normalTypeTextColor &&
        other.normalTypeHighlightTextColor == normalTypeHighlightTextColor &&
        other.primaryTypeBackgroundColor == primaryTypeBackgroundColor &&
        other.primaryTypeHighlightColor == primaryTypeHighlightColor &&
        other.primaryTypeTextColor == primaryTypeTextColor &&
        other.primaryTypeHighlightTextColor == primaryTypeHighlightTextColor &&
        other.plainBackgroundColor == plainBackgroundColor &&
        other.plainTextColor == plainTextColor &&
        other.plainHighlightTextColor == plainHighlightTextColor &&
        other.disabledBackgroundColor == disabledBackgroundColor &&
        other.disabledTextColor == disabledTextColor &&
        other.loadingPadding == loadingPadding;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>(
        'largeSizeHeight', largeSizeHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'largeSizeTextStyle', largeSizeTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'largeSizePadding', largeSizePadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'mediumSizeHeight', mediumSizeHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'mediumSizeTextStyle', mediumSizeTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'mediumSizePadding', mediumSizePadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'smallSizeHeight', smallSizeHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'smallSizeTextStyle', smallSizeTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'smallSizePadding', smallSizePadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'normalTypeBackgroundColor', normalTypeBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'normalTypeHighlightColor', normalTypeHighlightColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'normalTypeTextColor', normalTypeTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'normalTypeHighlightTextColor', normalTypeHighlightTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'primaryTypeBackgroundColor', primaryTypeBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'primaryTypeHighlightColor', primaryTypeHighlightColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'primaryTypeTextColor', primaryTypeTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'primaryTypeHighlightTextColor', primaryTypeHighlightTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'plainBackgroundColor', plainBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('plainTextColor', plainTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'plainHighlightTextColor', plainHighlightTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'disabledBackgroundColor', disabledBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'disabledTextColor', disabledTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'loadingPadding', loadingPadding,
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
