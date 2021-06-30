part of 'toast.dart';

/// 轻提示主题数据
@immutable
class DSToastThemeData with Diagnosticable {
  /// 单选框样式
  const DSToastThemeData({
    this.textTypeMinWidth,
    this.textTypeMinHeight,
    this.textTypeMaxWidthRatio,
    this.textTypePadding,
    this.iconTypeWidth,
    this.iconTypeHeight,
    this.iconTypePadding,
    this.iconSize,
    this.iconColor,
    this.iconTextSpacer,
    this.textFontSize,
    this.textColor,
    this.backgroundColor,
    this.borderRadius,
  });

  /// 亮色
  const DSToastThemeData.light({
    this.textTypeMinWidth = 120,
    this.textTypeMinHeight = 32,
    this.textTypeMaxWidthRatio = 0.6,
    this.textTypePadding =
        const EdgeInsets.symmetric(vertical: 7, horizontal: 34),
    this.iconTypeWidth = 120,
    this.iconTypeHeight = 120,
    this.iconTypePadding =
        const EdgeInsets.only(left: 28, right: 28, top: 20, bottom: 16),
    this.iconSize = 32,
    this.iconColor = const Color(0xFFFFFFFF),
    this.iconTextSpacer = 12,
    this.textFontSize = 13,
    this.textColor = const Color(0xFFFFFFFF),
    this.backgroundColor = const Color(0xB3000000),
    this.borderRadius = 8,
  });

  /// 暗色
  const DSToastThemeData.dark({
    this.textTypeMinWidth = 120,
    this.textTypeMinHeight = 32,
    this.textTypeMaxWidthRatio = 0.6,
    this.textTypePadding =
        const EdgeInsets.symmetric(vertical: 7, horizontal: 34),
    this.iconTypeWidth = 120,
    this.iconTypeHeight = 120,
    this.iconTypePadding =
        const EdgeInsets.only(left: 28, right: 28, top: 20, bottom: 16),
    this.iconSize = 32,
    this.iconColor = const Color(0xFFFFFFFF),
    this.iconTextSpacer = 12,
    this.textFontSize = 13,
    this.textColor = const Color(0xFFFFFFFF),
    this.backgroundColor = const Color(0xB3000000),
    this.borderRadius = 8,
  });

  /// 文本类型最小宽度
  final double? textTypeMinWidth;

  /// 文本类型最小高度
  final double? textTypeMinHeight;

  /// 文本类型最大宽度系数
  final double? textTypeMaxWidthRatio;

  /// 文本类型内边距
  final EdgeInsetsGeometry? textTypePadding;

  /// 图标类型宽度
  final double? iconTypeWidth;

  /// 图标类型高度
  final double? iconTypeHeight;

  /// 图标类型内边距
  final EdgeInsetsGeometry? iconTypePadding;

  /// 图标大小
  final double? iconSize;

  /// 图标颜色
  final Color? iconColor;

  /// 图标与文本间距
  final double? iconTextSpacer;

  /// 文本大小
  final double? textFontSize;

  /// 文本颜色
  final Color? textColor;

  /// 背景颜色
  final Color? backgroundColor;

  /// 圆角
  final double? borderRadius;

  /// 复制
  DSToastThemeData copyWith({
    double? textTypeMinWidth,
    double? textTypeMinHeight,
    double? textTypeMaxWidthRatio,
    EdgeInsetsGeometry? textTypePadding,
    double? iconTypeWidth,
    double? iconTypeHeight,
    EdgeInsetsGeometry? iconTypePadding,
    double? iconSize,
    Color? iconColor,
    double? iconTextSpacer,
    double? textFontSize,
    Color? textColor,
    Color? backgroundColor,
    double? borderRadius,
  }) {
    return DSToastThemeData(
      textTypeMinWidth: textTypeMinWidth ?? this.textTypeMinWidth,
      textTypeMinHeight: textTypeMinHeight ?? this.textTypeMinHeight,
      textTypeMaxWidthRatio:
          textTypeMaxWidthRatio ?? this.textTypeMaxWidthRatio,
      textTypePadding: textTypePadding ?? this.textTypePadding,
      iconTypeWidth: iconTypeWidth ?? this.iconTypeWidth,
      iconTypeHeight: iconTypeHeight ?? this.iconTypeHeight,
      iconTypePadding: iconTypePadding ?? this.iconTypePadding,
      iconSize: iconSize ?? this.iconSize,
      iconColor: iconColor ?? this.iconColor,
      iconTextSpacer: iconTextSpacer ?? this.iconTextSpacer,
      textFontSize: textFontSize ?? this.textFontSize,
      textColor: textColor ?? this.textColor,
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
      textTypePadding: other?.textTypePadding,
      iconTypeWidth: other?.iconTypeWidth,
      iconTypeHeight: other?.iconTypeHeight,
      iconTypePadding: other?.iconTypePadding,
      iconSize: other?.iconSize,
      iconColor: other?.iconColor,
      iconTextSpacer: other?.iconTextSpacer,
      textFontSize: other?.textFontSize,
      textColor: other?.textColor,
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
      textTypePadding:
          EdgeInsetsGeometry.lerp(a?.textTypePadding, b?.textTypePadding, t),
      iconTypeWidth: lerpDouble(a?.iconTypeWidth, b?.iconTypeWidth, t),
      iconTypeHeight: lerpDouble(a?.iconTypeHeight, b?.iconTypeHeight, t),
      iconTypePadding:
          EdgeInsetsGeometry.lerp(a?.iconTypePadding, b?.iconTypePadding, t),
      iconSize: lerpDouble(a?.iconSize, b?.iconSize, t),
      iconColor: Color.lerp(a?.iconColor, b?.iconColor, t),
      iconTextSpacer: lerpDouble(a?.iconTextSpacer, b?.iconTextSpacer, t),
      textFontSize: lerpDouble(a?.textFontSize, b?.textFontSize, t),
      textColor: Color.lerp(a?.textColor, b?.textColor, t),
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
      textTypePadding,
      iconTypeWidth,
      iconTypeHeight,
      iconTypePadding,
      iconSize,
      iconColor,
      iconTextSpacer,
      textFontSize,
      textColor,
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
        other.textTypePadding == textTypePadding &&
        other.iconTypeWidth == iconTypeWidth &&
        other.iconTypeHeight == iconTypeHeight &&
        other.iconTypePadding == iconTypePadding &&
        other.iconSize == iconSize &&
        other.iconColor == iconColor &&
        other.iconTextSpacer == iconTextSpacer &&
        other.textFontSize == textFontSize &&
        other.textColor == textColor &&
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
    properties.add(DiagnosticsProperty<EdgeInsetsGeometry>(
        'textTypePadding', textTypePadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('iconTypeWidth', iconTypeWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('iconTypeHeight', iconTypeHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsetsGeometry>(
        'iconTypePadding', iconTypePadding,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<double>('iconSize', iconSize, defaultValue: null));
    properties.add(
        DiagnosticsProperty<Color>('iconColor', iconColor, defaultValue: null));
    properties.add(DiagnosticsProperty<double>('iconTextSpacer', iconTextSpacer,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('textFontSize', textFontSize,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<Color>('textColor', textColor, defaultValue: null));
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
