part of 'cell.dart';

/// 单元格主题数据
@immutable
class DSCellThemeData with Diagnosticable {
  /// 构造
  const DSCellThemeData({
    this.minHeight,
    this.margin,
    this.padding,
    this.backgroundColor,
    this.highlightColor,
    this.borderWidth,
    this.borderColor,
    this.titleTextStyle,
    this.valueTextStyle,
    this.labelTextStyle,
    this.iconSize,
    this.rightIconColor,
    this.leftIconPadding,
    this.rightIconPadding,
    this.titleValueTextSpacer,
  });

  /// 亮色
  const DSCellThemeData.light({
    this.minHeight = 48,
    this.margin = const EdgeInsets.only(left: 12),
    this.padding = const EdgeInsets.only(top: 12, bottom: 12, right: 12),
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.borderWidth = 0.5,
    this.borderColor = const Color(0xFFF1F2F5),
    this.highlightColor = const Color(0xFFF1F2F5),
    this.titleTextStyle = const TextStyle(
      debugLabel: 'DSCellThemeData.light titleTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w500,
      color: wbTypographyLightColor,
    ),
    this.valueTextStyle = const TextStyle(
      debugLabel: 'DSCellThemeData.light valueTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w500,
      color: Color(0xFF858C96),
    ),
    this.labelTextStyle = const TextStyle(
      debugLabel: 'DSCellThemeData.light labelTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: Color(0xFF858C96),
    ),
    this.iconSize = 12,
    this.rightIconColor = const Color(0xFF27292b),
    this.leftIconPadding = const EdgeInsets.only(right: 8),
    this.rightIconPadding = const EdgeInsets.only(left: 4),
    this.titleValueTextSpacer = 8,
  });

  /// 暗色
  const DSCellThemeData.dark({
    this.minHeight = 48,
    this.margin = const EdgeInsets.only(left: 12),
    this.padding = const EdgeInsets.only(top: 12, bottom: 12, right: 12),
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.borderWidth = 0.5,
    this.borderColor = const Color(0xFFF1F2F5),
    this.highlightColor = const Color(0xFFF1F2F5),
    this.titleTextStyle = const TextStyle(
      debugLabel: 'DSCellThemeData.dark titleTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w500,
      color: wbTypographyDarkColor,
    ),
    this.valueTextStyle = const TextStyle(
      debugLabel: 'DSCellThemeData.dark valueTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w500,
      color: Color(0xFF858C96),
    ),
    this.labelTextStyle = const TextStyle(
      debugLabel: 'DSCellThemeData.dark labelTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: Color(0xFF858C96),
    ),
    this.iconSize = 12,
    this.rightIconColor = const Color(0xFF27292b),
    this.leftIconPadding = const EdgeInsets.only(right: 8),
    this.rightIconPadding = const EdgeInsets.only(left: 4),
    this.titleValueTextSpacer = 8,
  });

  /// 最小高度
  final double? minHeight;

  /// 纵向内边距
  final EdgeInsets? margin;

  /// 横向内边距
  final EdgeInsets? padding;

  /// 背景
  final Color? backgroundColor;

  /// 边框宽度
  final double? borderWidth;

  /// 边框颜色
  final Color? borderColor;

  /// 点击长按背景颜色
  final Color? highlightColor;

  /// 标题字体样式
  final TextStyle? titleTextStyle;

  /// 右侧内容样式
  final TextStyle? valueTextStyle;

  /// 描述信息字体样式
  final TextStyle? labelTextStyle;

  /// 图标大小
  final double? iconSize;

  /// 右侧图标颜色
  final Color? rightIconColor;

  /// 左侧图标右边距
  final EdgeInsets? leftIconPadding;

  /// 右侧图标左边距
  final EdgeInsets? rightIconPadding;

  /// 标题与内容间距
  final double? titleValueTextSpacer;

  /// 复制
  DSCellThemeData copyWith({
    double? minHeight,
    EdgeInsets? margin,
    EdgeInsets? padding,
    Color? backgroundColor,
    double? borderWidth,
    Color? borderColor,
    Color? highlightColor,
    TextStyle? titleTextStyle,
    TextStyle? labelTextStyle,
    TextStyle? valueTextStyle,
    double? iconSize,
    Color? rightIconColor,
    EdgeInsets? leftIconPadding,
    EdgeInsets? rightIconPadding,
    double? titleValueTextSpacer,
  }) {
    return DSCellThemeData(
      minHeight: minHeight ?? this.minHeight,
      margin: margin ?? this.margin,
      padding: padding ?? this.padding,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderColor: borderColor ?? this.borderColor,
      highlightColor: highlightColor ?? this.highlightColor,
      titleTextStyle: titleTextStyle ?? this.titleTextStyle,
      valueTextStyle: valueTextStyle ?? this.valueTextStyle,
      labelTextStyle: labelTextStyle ?? this.labelTextStyle,
      iconSize: iconSize ?? this.iconSize,
      rightIconColor: rightIconColor ?? this.rightIconColor,
      leftIconPadding: leftIconPadding ?? this.leftIconPadding,
      rightIconPadding: rightIconPadding ?? this.rightIconPadding,
      titleValueTextSpacer: titleValueTextSpacer ?? this.titleValueTextSpacer,
    );
  }

  /// 合并
  DSCellThemeData merge(DSCellThemeData? other) {
    return copyWith(
      minHeight: other?.minHeight,
      margin: other?.margin,
      padding: other?.padding,
      backgroundColor: other?.backgroundColor,
      borderWidth: other?.borderWidth,
      borderColor: other?.borderColor,
      highlightColor: other?.highlightColor,
      titleTextStyle: other?.titleTextStyle,
      valueTextStyle: other?.valueTextStyle,
      labelTextStyle: other?.labelTextStyle,
      iconSize: other?.iconSize,
      rightIconColor: other?.rightIconColor,
      leftIconPadding: other?.leftIconPadding,
      rightIconPadding: other?.rightIconPadding,
      titleValueTextSpacer: other?.titleValueTextSpacer,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSCellThemeData lerp(
      DSCellThemeData? a, DSCellThemeData? b, double t) {
    return DSCellThemeData(
      minHeight: lerpDouble(a?.minHeight, b?.minHeight, t),
      margin: EdgeInsets.lerp(a?.margin, b?.margin, t),
      padding: EdgeInsets.lerp(a?.padding, b?.padding, t),
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      borderWidth: lerpDouble(a?.borderWidth, b?.borderWidth, t),
      borderColor: Color.lerp(a?.borderColor, b?.borderColor, t),
      highlightColor: Color.lerp(a?.highlightColor, b?.highlightColor, t),
      titleTextStyle: TextStyle.lerp(a?.titleTextStyle, b?.titleTextStyle, t),
      valueTextStyle: TextStyle.lerp(a?.valueTextStyle, b?.valueTextStyle, t),
      labelTextStyle: TextStyle.lerp(a?.labelTextStyle, b?.labelTextStyle, t),
      iconSize: lerpDouble(a?.iconSize, b?.iconSize, t),
      rightIconColor: Color.lerp(a?.rightIconColor, b?.rightIconColor, t),
      leftIconPadding:
          EdgeInsets.lerp(a?.leftIconPadding, b?.leftIconPadding, t),
      rightIconPadding:
          EdgeInsets.lerp(a?.rightIconPadding, b?.rightIconPadding, t),
      titleValueTextSpacer:
          lerpDouble(a?.titleValueTextSpacer, b?.titleValueTextSpacer, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      minHeight,
      margin,
      padding,
      backgroundColor,
      borderWidth,
      borderColor,
      titleTextStyle,
      highlightColor,
      valueTextStyle,
      labelTextStyle,
      iconSize,
      rightIconColor,
      leftIconPadding,
      rightIconPadding,
      titleValueTextSpacer,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSCellThemeData &&
        other.minHeight == minHeight &&
        other.margin == margin &&
        other.padding == padding &&
        other.backgroundColor == backgroundColor &&
        other.borderWidth == borderWidth &&
        other.borderColor == borderColor &&
        other.highlightColor == highlightColor &&
        other.titleTextStyle == titleTextStyle &&
        other.valueTextStyle == valueTextStyle &&
        other.labelTextStyle == labelTextStyle &&
        other.iconSize == iconSize &&
        other.rightIconColor == rightIconColor &&
        other.leftIconPadding == leftIconPadding &&
        other.rightIconPadding == rightIconPadding &&
        other.titleValueTextSpacer == titleValueTextSpacer;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>('minHeight', minHeight,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<EdgeInsets>('margin', margin, defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>('padding', padding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'backgroundColor', backgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderWidth', borderWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('borderColor', borderColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('highlightColor', highlightColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'titleTextStyle', titleTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'valueTextStyle', valueTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'labelTextStyle', labelTextStyle,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<double>('iconSize', iconSize, defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('rightIconColor', rightIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'leftIconPadding', leftIconPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'rightIconPadding', rightIconPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'titleValueTextSpacer', titleValueTextSpacer,
        defaultValue: null));
  }
}

/// 单元格主题
class DSCellTheme extends InheritedTheme {
  /// 构造
  const DSCellTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSCellThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSCellTheme.of(context).merge(data);
        return DSCellTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSCellThemeData data;

  /// 上下文主题数据
  static DSCellThemeData of(BuildContext context) {
    final DSCellTheme? cellTheme =
        context.dependOnInheritedWidgetOfExactType<DSCellTheme>();
    return cellTheme?.data ?? DSTheme.of(context).cellThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSCellTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSCellTheme oldWidget) => data != oldWidget.data;
}
