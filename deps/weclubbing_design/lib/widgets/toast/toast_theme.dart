part of 'toast.dart';

/// 轻提示主题数据
@immutable
class DSToastThemeData with Diagnosticable {
  /// 单选框样式
  const DSToastThemeData({
    this.padding,
    this.textTypeMinWidth,
    this.textTypeMinHeight,
    this.textTypeMaxWidthRatio,
    this.iconTypeWidth,
    this.iconTypeHeight,
    this.iconTypePadding,
    this.iconSize,
    this.iconColor,
    this.iconTextSpacer,
    this.textStyle,
    this.backgroundColor,
    this.borderRadius,
  });

  /// 亮色
  const DSToastThemeData.light({
    this.padding = const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
    this.textTypeMinWidth = 120,
    this.textTypeMinHeight = 32,
    this.textTypeMaxWidthRatio = 0.6,
    this.iconTypeWidth = 120,
    this.iconTypeHeight = 120,
    this.iconTypePadding =
        const EdgeInsets.only(left: 12, right: 12, top: 36, bottom: 24),
    this.iconSize = 32,
    this.iconColor = const Color(0xFFFFFFFF),
    this.iconTextSpacer = 10,
    this.textStyle = const TextStyle(
      debugLabel: 'DSToastThemeData.light textStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: Color(0xFFFFFFFF),
    ),
    this.backgroundColor = const Color(0x80000000),
    this.borderRadius = 8,
  });

  /// 暗色
  const DSToastThemeData.dark({
    this.padding = const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
    this.textTypeMinWidth = 120,
    this.textTypeMinHeight = 32,
    this.textTypeMaxWidthRatio = 0.6,
    this.iconTypeWidth = 120,
    this.iconTypeHeight = 120,
    this.iconTypePadding =
        const EdgeInsets.only(left: 44, right: 44, top: 36, bottom: 24),
    this.iconSize = 32,
    this.iconColor = const Color(0xFFFFFFFF),
    this.iconTextSpacer = 10,
    this.textStyle = const TextStyle(
      debugLabel: 'DSToastThemeData.dark textStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: Color(0xFFFFFFFF),
    ),
    this.backgroundColor = const Color(0x80000000),
    this.borderRadius = 8,
  });

  /// 文本类型内边距
  final EdgeInsets? padding;

  /// 文本类型最小宽度
  final double? textTypeMinWidth;

  /// 文本类型最小高度
  final double? textTypeMinHeight;

  /// 文本类型最大宽度系数
  final double? textTypeMaxWidthRatio;

  /// 图标类型宽度
  final double? iconTypeWidth;

  /// 图标类型高度
  final double? iconTypeHeight;

  /// 图标类型内边距
  final EdgeInsets? iconTypePadding;

  /// 图标大小
  final double? iconSize;

  /// 图标颜色
  final Color? iconColor;

  /// 图标与文本间距
  final double? iconTextSpacer;

  /// 文本样式
  final TextStyle? textStyle;

  /// 背景颜色
  final Color? backgroundColor;

  /// 圆角
  final double? borderRadius;

  /// 复制
  DSToastThemeData copyWith({
    double? textTypeMinWidth,
    double? textTypeMinHeight,
    double? textTypeMaxWidthRatio,
    EdgeInsets? padding,
    double? iconTypeWidth,
    double? iconTypeHeight,
    EdgeInsets? iconTypePadding,
    double? iconSize,
    Color? iconColor,
    double? iconTextSpacer,
    double? textFontSize,
    TextStyle? textStyle,
    Color? backgroundColor,
    double? borderRadius,
  }) {
    return DSToastThemeData(
      textTypeMinWidth: textTypeMinWidth ?? this.textTypeMinWidth,
      textTypeMinHeight: textTypeMinHeight ?? this.textTypeMinHeight,
      textTypeMaxWidthRatio:
          textTypeMaxWidthRatio ?? this.textTypeMaxWidthRatio,
      padding: padding ?? this.padding,
      iconTypeWidth: iconTypeWidth ?? this.iconTypeWidth,
      iconTypeHeight: iconTypeHeight ?? this.iconTypeHeight,
      iconTypePadding: iconTypePadding ?? this.iconTypePadding,
      iconSize: iconSize ?? this.iconSize,
      iconColor: iconColor ?? this.iconColor,
      iconTextSpacer: iconTextSpacer ?? this.iconTextSpacer,
      textStyle: textStyle ?? this.textStyle,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  /// 合并
  DSToastThemeData merge(DSToastThemeData? other) {
    return copyWith(
      textTypeMinWidth: other?.textTypeMinWidth,
      textTypeMinHeight: other?.textTypeMinHeight,
      textTypeMaxWidthRatio: other?.textTypeMaxWidthRatio,
      padding: other?.padding,
      iconTypeWidth: other?.iconTypeWidth,
      iconTypeHeight: other?.iconTypeHeight,
      iconTypePadding: other?.iconTypePadding,
      iconSize: other?.iconSize,
      iconColor: other?.iconColor,
      iconTextSpacer: other?.iconTextSpacer,
      textStyle: other?.textStyle,
      backgroundColor: other?.backgroundColor,
      borderRadius: other?.borderRadius,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSToastThemeData lerp(
      DSToastThemeData? a, DSToastThemeData? b, double t) {
    return DSToastThemeData(
      textTypeMinWidth: lerpDouble(a?.textTypeMinWidth, b?.textTypeMinWidth, t),
      textTypeMinHeight:
          lerpDouble(a?.textTypeMinHeight, b?.textTypeMinHeight, t),
      textTypeMaxWidthRatio:
          lerpDouble(a?.textTypeMaxWidthRatio, b?.textTypeMaxWidthRatio, t),
      padding: EdgeInsets.lerp(a?.padding, b?.padding, t),
      iconTypeWidth: lerpDouble(a?.iconTypeWidth, b?.iconTypeWidth, t),
      iconTypeHeight: lerpDouble(a?.iconTypeHeight, b?.iconTypeHeight, t),
      iconTypePadding:
          EdgeInsets.lerp(a?.iconTypePadding, b?.iconTypePadding, t),
      iconSize: lerpDouble(a?.iconSize, b?.iconSize, t),
      iconColor: Color.lerp(a?.iconColor, b?.iconColor, t),
      iconTextSpacer: lerpDouble(a?.iconTextSpacer, b?.iconTextSpacer, t),
      textStyle: TextStyle.lerp(a?.textStyle, b?.textStyle, t),
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      borderRadius: lerpDouble(a?.borderRadius, b?.borderRadius, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      textTypeMinWidth,
      textTypeMinHeight,
      textTypeMaxWidthRatio,
      padding,
      iconTypeWidth,
      iconTypeHeight,
      iconTypePadding,
      iconSize,
      iconColor,
      iconTextSpacer,
      textStyle,
      backgroundColor,
      borderRadius,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSToastThemeData &&
        other.textTypeMinWidth == textTypeMinWidth &&
        other.textTypeMinHeight == textTypeMinHeight &&
        other.textTypeMaxWidthRatio == textTypeMaxWidthRatio &&
        other.padding == padding &&
        other.iconTypeWidth == iconTypeWidth &&
        other.iconTypeHeight == iconTypeHeight &&
        other.iconTypePadding == iconTypePadding &&
        other.iconSize == iconSize &&
        other.iconColor == iconColor &&
        other.iconTextSpacer == iconTextSpacer &&
        other.textStyle == textStyle &&
        other.backgroundColor == backgroundColor &&
        other.borderRadius == borderRadius;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>(
        'textTypeMinWidth', textTypeMinWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'textTypeMinHeight', textTypeMinHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'textTypeMaxWidthRatio', textTypeMaxWidthRatio,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>('padding', padding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('iconTypeWidth', iconTypeWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('iconTypeHeight', iconTypeHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'iconTypePadding', iconTypePadding,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<double>('iconSize', iconSize, defaultValue: null));
    properties.add(
        DiagnosticsProperty<Color>('iconColor', iconColor, defaultValue: null));
    properties.add(DiagnosticsProperty<double>('iconTextSpacer', iconTextSpacer,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>('textStyle', textStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'backgroundColor', backgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderRadius', borderRadius,
        defaultValue: null));
  }
}

/// 轻提示主题
class DSToastTheme extends InheritedTheme {
  /// 构造
  const DSToastTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSToastThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSToastTheme.of(context).merge(data);
        return DSToastTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSToastThemeData data;

  /// 上下文主题数据
  static DSToastThemeData of(BuildContext context) {
    final DSToastTheme? toastTheme =
        context.dependOnInheritedWidgetOfExactType<DSToastTheme>();
    return toastTheme?.data ?? DSTheme.of(context).toastThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSToastTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSToastTheme oldWidget) => data != oldWidget.data;
}
