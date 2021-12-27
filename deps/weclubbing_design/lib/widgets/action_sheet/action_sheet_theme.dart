part of 'action_sheet.dart';

/// 动作面板主题数据
@immutable
class DSActionSheetThemeData with Diagnosticable {
  /// 构造
  const DSActionSheetThemeData({
    this.maxWidth,
    this.maxHeightRatio,
    this.borderRadius,
    this.margin,
    this.backgroundColor,
    this.titleHeight,
    this.titlePadding,
    this.titleTextStyle,
    this.itemHeight,
    this.itemPadding,
    this.itemBackgroundColor,
    this.itemHighlightColor,
    this.itemTextStyle,
    this.itemDisabledColor,
    this.itemCancelColor,
    this.itemBorderColor,
    this.itemBorderWidth,
  });

  /// 亮色
  const DSActionSheetThemeData.light({
    this.maxWidth = 351,
    this.maxHeightRatio = 0.5,
    this.borderRadius = 12,
    this.margin = const EdgeInsets.only(left: 12, right: 12, bottom: 12),
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.titleHeight = 46,
    this.titlePadding =
        const EdgeInsets.only(left: 20, right: 20, bottom: 8, top: 16),
    this.titleTextStyle = const TextStyle(
      debugLabel: 'DSActionSheetThemeData.light titleTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: Color(0xFF858C96),
    ),
    this.itemHeight = 48,
    this.itemPadding = const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
    this.itemBackgroundColor = const Color(0xFFFFFFFF),
    this.itemHighlightColor = const Color(0xFFF1F2F5),
    this.itemTextStyle = const TextStyle(
      debugLabel: 'DSActionSheetThemeData.light itemTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w500,
      color: wbTypographyLightColor,
    ),
    this.itemDisabledColor = const Color(0xFF858C96),
    this.itemCancelColor = const Color(0xFF858C96),
    this.itemBorderColor = const Color(0xFFF1F2F5),
    this.itemBorderWidth = 0.5,
  });

  /// 暗色
  const DSActionSheetThemeData.dark({
    this.maxWidth = 351,
    this.maxHeightRatio = 0.5,
    this.borderRadius = 12,
    this.margin = const EdgeInsets.only(left: 12, right: 12, bottom: 12),
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.titleHeight = 46,
    this.titlePadding =
        const EdgeInsets.only(left: 20, right: 20, bottom: 8, top: 16),
    this.titleTextStyle = const TextStyle(
      debugLabel: 'DSActionSheetThemeData.dark titleTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: Color(0xFF858C96),
    ),
    this.itemHeight = 48,
    this.itemPadding = const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
    this.itemBackgroundColor = const Color(0xFFFFFFFF),
    this.itemHighlightColor = const Color(0xFFF1F2F5),
    this.itemTextStyle = const TextStyle(
      debugLabel: 'DSActionSheetThemeData.dark itemTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w500,
      color: wbTypographyDarkColor,
    ),
    this.itemDisabledColor = const Color(0xFF858C96),
    this.itemCancelColor = const Color(0xFF858C96),
    this.itemBorderColor = const Color(0xFFF1F2F5),
    this.itemBorderWidth = 0.5,
  });

  /// 最大宽度
  final double? maxWidth;

  /// 最大高度系数
  final double? maxHeightRatio;

  /// 圆角
  final double? borderRadius;

  /// 内边距
  final EdgeInsets? margin;

  /// 背景颜色
  final Color? backgroundColor;

  /// 头部高度
  final double? titleHeight;

  /// 头部内边距
  final EdgeInsets? titlePadding;

  /// 头部文本颜色
  final TextStyle? titleTextStyle;

  /// 选项高度
  final double? itemHeight;

  /// 选项内边距
  final EdgeInsets? itemPadding;

  /// 选项背景颜色
  final Color? itemBackgroundColor;

  /// 选项高亮颜色
  final Color? itemHighlightColor;

  /// 选项文本颜色
  final TextStyle? itemTextStyle;

  /// 选项禁用文本颜色
  final Color? itemDisabledColor;

  /// 选项取消文本颜色
  final Color? itemCancelColor;

  /// 选项分割线颜色
  final Color? itemBorderColor;

  /// 选项分割线卷度
  final double? itemBorderWidth;

  /// 复制
  DSActionSheetThemeData copyWith({
    double? maxWidth,
    double? maxHeightRatio,
    double? borderRadius,
    EdgeInsets? margin,
    Color? backgroundColor,
    double? titleHeight,
    EdgeInsets? titlePadding,
    TextStyle? titleTextStyle,
    double? itemHeight,
    EdgeInsets? itemPadding,
    Color? itemBackgroundColor,
    Color? itemHighlightColor,
    TextStyle? itemTextStyle,
    Color? itemDisabledColor,
    Color? itemCancelColor,
    Color? itemBorderColor,
    double? itemBorderWidth,
  }) {
    return DSActionSheetThemeData(
      maxWidth: maxWidth ?? this.maxWidth,
      maxHeightRatio: maxHeightRatio ?? this.maxHeightRatio,
      borderRadius: borderRadius ?? this.borderRadius,
      margin: margin ?? this.margin,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      titleHeight: titleHeight ?? this.titleHeight,
      titlePadding: titlePadding ?? this.titlePadding,
      titleTextStyle: titleTextStyle ?? this.titleTextStyle,
      itemHeight: itemHeight ?? this.itemHeight,
      itemPadding: itemPadding ?? this.itemPadding,
      itemBackgroundColor: itemBackgroundColor ?? this.itemBackgroundColor,
      itemHighlightColor: itemHighlightColor ?? this.itemHighlightColor,
      itemTextStyle: itemTextStyle ?? this.itemTextStyle,
      itemDisabledColor: itemDisabledColor ?? this.itemDisabledColor,
      itemCancelColor: itemCancelColor ?? this.itemCancelColor,
      itemBorderColor: itemBorderColor ?? this.itemBorderColor,
      itemBorderWidth: itemBorderWidth ?? this.itemBorderWidth,
    );
  }

  /// 合并
  DSActionSheetThemeData merge(DSActionSheetThemeData? other) {
    return copyWith(
      maxWidth: other?.maxWidth,
      maxHeightRatio: other?.maxHeightRatio,
      borderRadius: other?.borderRadius,
      margin: other?.margin,
      backgroundColor: other?.backgroundColor,
      titleHeight: other?.titleHeight,
      titlePadding: other?.titlePadding,
      titleTextStyle: other?.titleTextStyle,
      itemHeight: other?.itemHeight,
      itemPadding: other?.itemPadding,
      itemBackgroundColor: other?.itemBackgroundColor,
      itemHighlightColor: other?.itemHighlightColor,
      itemTextStyle: other?.itemTextStyle,
      itemDisabledColor: other?.itemDisabledColor,
      itemCancelColor: other?.itemCancelColor,
      itemBorderColor: other?.itemBorderColor,
      itemBorderWidth: other?.itemBorderWidth,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSActionSheetThemeData lerp(
      DSActionSheetThemeData? a, DSActionSheetThemeData? b, double t) {
    return DSActionSheetThemeData(
      maxWidth: lerpDouble(a?.maxWidth, b?.maxWidth, t),
      maxHeightRatio: lerpDouble(a?.maxHeightRatio, b?.maxHeightRatio, t),
      borderRadius: lerpDouble(a?.borderRadius, b?.borderRadius, t),
      margin: EdgeInsets.lerp(a?.margin, b?.margin, t),
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      titleHeight: lerpDouble(a?.titleHeight, b?.titleHeight, t),
      titlePadding: EdgeInsets.lerp(a?.titlePadding, b?.titlePadding, t),
      titleTextStyle: TextStyle.lerp(a?.titleTextStyle, b?.titleTextStyle, t),
      itemHeight: lerpDouble(a?.itemHeight, b?.itemHeight, t),
      itemPadding: EdgeInsets.lerp(a?.itemPadding, b?.itemPadding, t),
      itemBackgroundColor:
          Color.lerp(a?.itemBackgroundColor, b?.itemBackgroundColor, t),
      itemHighlightColor:
          Color.lerp(a?.itemHighlightColor, b?.itemHighlightColor, t),
      itemTextStyle: TextStyle.lerp(a?.itemTextStyle, b?.itemTextStyle, t),
      itemDisabledColor:
          Color.lerp(a?.itemDisabledColor, b?.itemDisabledColor, t),
      itemCancelColor: Color.lerp(a?.itemCancelColor, b?.itemCancelColor, t),
      itemBorderColor: Color.lerp(a?.itemBorderColor, b?.itemBorderColor, t),
      itemBorderWidth: lerpDouble(a?.itemBorderWidth, b?.itemBorderWidth, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      maxWidth,
      maxHeightRatio,
      borderRadius,
      margin,
      backgroundColor,
      titleHeight,
      titlePadding,
      titleTextStyle,
      itemHeight,
      itemPadding,
      itemBackgroundColor,
      itemHighlightColor,
      itemTextStyle,
      itemDisabledColor,
      itemCancelColor,
      itemBorderColor,
      itemBorderWidth,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSActionSheetThemeData &&
        other.maxWidth == maxWidth &&
        other.maxHeightRatio == maxHeightRatio &&
        other.borderRadius == borderRadius &&
        other.margin == margin &&
        other.backgroundColor == backgroundColor &&
        other.titleHeight == titleHeight &&
        other.titlePadding == titlePadding &&
        other.titleTextStyle == titleTextStyle &&
        other.itemHeight == itemHeight &&
        other.itemPadding == itemPadding &&
        other.itemBackgroundColor == itemBackgroundColor &&
        other.itemHighlightColor == itemHighlightColor &&
        other.itemTextStyle == itemTextStyle &&
        other.itemDisabledColor == itemDisabledColor &&
        other.itemCancelColor == itemCancelColor &&
        other.itemBorderColor == itemBorderColor &&
        other.itemBorderWidth == itemBorderWidth;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
        DiagnosticsProperty<double>('maxWidth', maxWidth, defaultValue: null));
    properties.add(DiagnosticsProperty<double>('maxHeightRatio', maxHeightRatio,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderRadius', borderRadius,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<EdgeInsets>('margin', margin, defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'backgroundColor', backgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('titleHeight', titleHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>('titlePadding', titlePadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'titleTextStyle', titleTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('itemHeight', itemHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>('itemPadding', itemPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'itemBackgroundColor', itemBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'itemHighlightColor', itemHighlightColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'itemTextStyle', itemTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'itemDisabledColor', itemDisabledColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'itemCancelColor', itemCancelColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'itemBorderWidth', itemBorderWidth,
        defaultValue: null));
  }
}

/// 按钮主题
class DSActionSheetTheme extends InheritedTheme {
  /// 构造
  const DSActionSheetTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSActionSheetThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSActionSheetTheme.of(context).merge(data);
        return DSActionSheetTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSActionSheetThemeData data;

  /// 上下文主题数据
  static DSActionSheetThemeData of(BuildContext context) {
    final DSActionSheetTheme? actionSheetTheme =
        context.dependOnInheritedWidgetOfExactType<DSActionSheetTheme>();
    return actionSheetTheme?.data ?? DSTheme.of(context).actionSheetThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSActionSheetTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSActionSheetTheme oldWidget) =>
      data != oldWidget.data;
}
