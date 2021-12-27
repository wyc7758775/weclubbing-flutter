part of 'action_sheet.dart';

/// 动作面板主题数据
@immutable
class DSActionSheetThemeData with Diagnosticable {
  /// 构造
  const DSActionSheetThemeData({
    this.actionSheetMaxWidth,
    this.actionSheetMaxHeightRatio,
    this.actionSheetBorderRadius,
    this.actionSheetMargin,
    this.actionSheetBackgroundColor,
    this.actionSheetTitleHeight,
    this.actionSheetTitlePadding,
    this.actionSheetTitleColor,
    this.actionSheetTitleFontSize,
    this.actionSheetItemHeight,
    this.actionSheetItemPadding,
    this.actionSheetItemBackgroundColor,
    this.actionSheetItemHighlightColor,
    this.actionSheetItemColor,
    this.actionSheetItemFontSize,
    this.actionSheetItemDisabledColor,
    this.actionSheetItemCancelColor,
    this.actionSheetItemBorderColor,
    this.actionSheetItemBorderWidth,
  });

  /// 亮色
  const DSActionSheetThemeData.light({
    this.actionSheetMaxWidth = 351,
    this.actionSheetMaxHeightRatio = 0.5,
    this.actionSheetBorderRadius = 12,
    this.actionSheetMargin =
        const EdgeInsets.only(left: 12, right: 12, bottom: 12),
    this.actionSheetBackgroundColor = const Color(0xFFFFFFFF),
    this.actionSheetTitleHeight = 46,
    this.actionSheetTitlePadding =
        const EdgeInsets.only(left: 20, right: 20, bottom: 8, top: 16),
    this.actionSheetTitleColor = const Color(0xFF858C96),
    this.actionSheetTitleFontSize = 13,
    this.actionSheetItemHeight = 48,
    this.actionSheetItemPadding =
        const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
    this.actionSheetItemBackgroundColor = const Color(0xFFFFFFFF),
    this.actionSheetItemHighlightColor = const Color(0xFFF1F2F5),
    this.actionSheetItemColor = const Color(0xFF27292B),
    this.actionSheetItemFontSize = 15,
    this.actionSheetItemDisabledColor = const Color(0xFF858C96),
    this.actionSheetItemCancelColor = const Color(0xFF858C96),
    this.actionSheetItemBorderColor = const Color(0xFFF1F2F5),
    this.actionSheetItemBorderWidth = 0.5,
  });

  /// 暗色
  const DSActionSheetThemeData.dark({
    this.actionSheetMaxWidth = 351,
    this.actionSheetMaxHeightRatio = 0.5,
    this.actionSheetBorderRadius = 12,
    this.actionSheetMargin =
        const EdgeInsets.only(left: 12, right: 12, bottom: 12),
    this.actionSheetBackgroundColor = const Color(0xFFFFFFFF),
    this.actionSheetTitleHeight = 46,
    this.actionSheetTitlePadding =
        const EdgeInsets.only(left: 20, right: 20, bottom: 8, top: 16),
    this.actionSheetTitleColor = const Color(0xFF858C96),
    this.actionSheetTitleFontSize = 13,
    this.actionSheetItemHeight = 48,
    this.actionSheetItemPadding =
        const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
    this.actionSheetItemBackgroundColor = const Color(0xFFFFFFFF),
    this.actionSheetItemHighlightColor = const Color(0xFFF1F2F5),
    this.actionSheetItemColor = const Color(0xFF27292B),
    this.actionSheetItemFontSize = 15,
    this.actionSheetItemDisabledColor = const Color(0xFF858C96),
    this.actionSheetItemCancelColor = const Color(0xFF858C96),
    this.actionSheetItemBorderColor = const Color(0xFFF1F2F5),
    this.actionSheetItemBorderWidth = 0.5,
  });

  /// 最大宽度
  final double? actionSheetMaxWidth;

  /// 最大高度系数
  final double? actionSheetMaxHeightRatio;

  /// 圆角
  final double? actionSheetBorderRadius;

  /// 内边距
  final EdgeInsets? actionSheetMargin;

  /// 背景颜色
  final Color? actionSheetBackgroundColor;

  /// 头部高度
  final double? actionSheetTitleHeight;

  /// 头部内边距
  final EdgeInsets? actionSheetTitlePadding;

  /// 头部文本颜色
  final Color? actionSheetTitleColor;

  /// 头部文本大小
  final double? actionSheetTitleFontSize;

  /// 选项高度
  final double? actionSheetItemHeight;

  /// 选项内边距
  final EdgeInsets? actionSheetItemPadding;

  /// 选项背景颜色
  final Color? actionSheetItemBackgroundColor;

  /// 选项高亮颜色
  final Color? actionSheetItemHighlightColor;

  /// 选项文本颜色
  final Color? actionSheetItemColor;

  /// 选项文本大小
  final double? actionSheetItemFontSize;

  /// 选项禁用文本颜色
  final Color? actionSheetItemDisabledColor;

  /// 选项取消文本颜色
  final Color? actionSheetItemCancelColor;

  /// 选项分割线颜色
  final Color? actionSheetItemBorderColor;

  /// 选项分割线卷度
  final double? actionSheetItemBorderWidth;

  /// 复制
  DSActionSheetThemeData copyWith({
    double? actionSheetMaxWidth,
    double? actionSheetMaxHeightRatio,
    double? actionSheetBorderRadius,
    EdgeInsets? actionSheetMargin,
    Color? actionSheetBackgroundColor,
    double? actionSheetTitleHeight,
    EdgeInsets? actionSheetTitlePadding,
    Color? actionSheetTitleColor,
    double? actionSheetTitleFontSize,
    double? actionSheetItemHeight,
    EdgeInsets? actionSheetItemPadding,
    Color? actionSheetItemBackgroundColor,
    Color? actionSheetItemHighlightColor,
    Color? actionSheetItemColor,
    double? actionSheetItemFontSize,
    Color? actionSheetItemDisabledColor,
    Color? actionSheetItemCancelColor,
    Color? actionSheetItemBorderColor,
    double? actionSheetItemBorderWidth,
  }) {
    return DSActionSheetThemeData(
      actionSheetMaxWidth: actionSheetMaxWidth ?? this.actionSheetMaxWidth,
      actionSheetMaxHeightRatio:
          actionSheetMaxHeightRatio ?? this.actionSheetMaxHeightRatio,
      actionSheetBorderRadius:
          actionSheetBorderRadius ?? this.actionSheetBorderRadius,
      actionSheetMargin: actionSheetMargin ?? this.actionSheetMargin,
      actionSheetBackgroundColor:
          actionSheetBackgroundColor ?? this.actionSheetBackgroundColor,
      actionSheetTitleHeight:
          actionSheetTitleHeight ?? this.actionSheetTitleHeight,
      actionSheetTitlePadding:
          actionSheetTitlePadding ?? this.actionSheetTitlePadding,
      actionSheetTitleColor:
          actionSheetTitleColor ?? this.actionSheetTitleColor,
      actionSheetTitleFontSize:
          actionSheetTitleFontSize ?? this.actionSheetTitleFontSize,
      actionSheetItemHeight:
          actionSheetItemHeight ?? this.actionSheetItemHeight,
      actionSheetItemPadding:
          actionSheetItemPadding ?? this.actionSheetItemPadding,
      actionSheetItemBackgroundColor:
          actionSheetItemBackgroundColor ?? this.actionSheetItemBackgroundColor,
      actionSheetItemHighlightColor:
          actionSheetItemHighlightColor ?? this.actionSheetItemHighlightColor,
      actionSheetItemColor: actionSheetItemColor ?? this.actionSheetItemColor,
      actionSheetItemFontSize:
          actionSheetItemFontSize ?? this.actionSheetItemFontSize,
      actionSheetItemDisabledColor:
          actionSheetItemDisabledColor ?? this.actionSheetItemDisabledColor,
      actionSheetItemCancelColor:
          actionSheetItemCancelColor ?? this.actionSheetItemCancelColor,
      actionSheetItemBorderColor:
          actionSheetItemBorderColor ?? this.actionSheetItemBorderColor,
      actionSheetItemBorderWidth:
          actionSheetItemBorderWidth ?? this.actionSheetItemBorderWidth,
    );
  }

  /// 合并
  DSActionSheetThemeData merge(DSActionSheetThemeData? other) {
    return copyWith(
      actionSheetMaxWidth: other?.actionSheetMaxWidth,
      actionSheetMaxHeightRatio: other?.actionSheetMaxHeightRatio,
      actionSheetBorderRadius: other?.actionSheetBorderRadius,
      actionSheetMargin: other?.actionSheetMargin,
      actionSheetBackgroundColor: other?.actionSheetBackgroundColor,
      actionSheetTitleHeight: other?.actionSheetTitleHeight,
      actionSheetTitlePadding: other?.actionSheetTitlePadding,
      actionSheetTitleColor: other?.actionSheetTitleColor,
      actionSheetTitleFontSize: other?.actionSheetTitleFontSize,
      actionSheetItemHeight: other?.actionSheetItemHeight,
      actionSheetItemPadding: other?.actionSheetItemPadding,
      actionSheetItemBackgroundColor: other?.actionSheetItemBackgroundColor,
      actionSheetItemHighlightColor: other?.actionSheetItemHighlightColor,
      actionSheetItemColor: other?.actionSheetItemColor,
      actionSheetItemFontSize: other?.actionSheetItemFontSize,
      actionSheetItemDisabledColor: other?.actionSheetItemDisabledColor,
      actionSheetItemCancelColor: other?.actionSheetItemCancelColor,
      actionSheetItemBorderColor: other?.actionSheetItemBorderColor,
      actionSheetItemBorderWidth: other?.actionSheetItemBorderWidth,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSActionSheetThemeData lerp(
      DSActionSheetThemeData? a, DSActionSheetThemeData? b, double t) {
    return DSActionSheetThemeData(
      actionSheetMaxWidth:
          lerpDouble(a?.actionSheetMaxWidth, b?.actionSheetMaxWidth, t),
      actionSheetMaxHeightRatio: lerpDouble(
          a?.actionSheetMaxHeightRatio, b?.actionSheetMaxHeightRatio, t),
      actionSheetBorderRadius:
          lerpDouble(a?.actionSheetBorderRadius, b?.actionSheetBorderRadius, t),
      actionSheetMargin:
          EdgeInsets.lerp(a?.actionSheetMargin, b?.actionSheetMargin, t),
      actionSheetBackgroundColor: Color.lerp(
          a?.actionSheetBackgroundColor, b?.actionSheetBackgroundColor, t),
      actionSheetTitleHeight:
          lerpDouble(a?.actionSheetTitleHeight, b?.actionSheetTitleHeight, t),
      actionSheetTitlePadding: EdgeInsets.lerp(
          a?.actionSheetTitlePadding, b?.actionSheetTitlePadding, t),
      actionSheetTitleColor:
          Color.lerp(a?.actionSheetTitleColor, b?.actionSheetTitleColor, t),
      actionSheetTitleFontSize: lerpDouble(
          a?.actionSheetTitleFontSize, b?.actionSheetTitleFontSize, t),
      actionSheetItemHeight:
          lerpDouble(a?.actionSheetItemHeight, b?.actionSheetItemHeight, t),
      actionSheetItemPadding: EdgeInsets.lerp(
          a?.actionSheetItemPadding, b?.actionSheetItemPadding, t),
      actionSheetItemBackgroundColor: Color.lerp(
          a?.actionSheetItemBackgroundColor,
          b?.actionSheetItemBackgroundColor,
          t),
      actionSheetItemHighlightColor: Color.lerp(
          a?.actionSheetItemHighlightColor,
          b?.actionSheetItemHighlightColor,
          t),
      actionSheetItemColor:
          Color.lerp(a?.actionSheetItemColor, b?.actionSheetItemColor, t),
      actionSheetItemFontSize:
          lerpDouble(a?.actionSheetItemFontSize, b?.actionSheetItemFontSize, t),
      actionSheetItemDisabledColor: Color.lerp(
          a?.actionSheetItemDisabledColor, b?.actionSheetItemDisabledColor, t),
      actionSheetItemCancelColor: Color.lerp(
          a?.actionSheetItemCancelColor, b?.actionSheetItemCancelColor, t),
      actionSheetItemBorderColor: Color.lerp(
          a?.actionSheetItemBorderColor, b?.actionSheetItemBorderColor, t),
      actionSheetItemBorderWidth: lerpDouble(
          a?.actionSheetItemBorderWidth, b?.actionSheetItemBorderWidth, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      actionSheetMaxWidth,
      actionSheetMaxHeightRatio,
      actionSheetBorderRadius,
      actionSheetMargin,
      actionSheetBackgroundColor,
      actionSheetTitleHeight,
      actionSheetTitlePadding,
      actionSheetTitleColor,
      actionSheetTitleFontSize,
      actionSheetItemHeight,
      actionSheetItemPadding,
      actionSheetItemBackgroundColor,
      actionSheetItemHighlightColor,
      actionSheetItemColor,
      actionSheetItemFontSize,
      actionSheetItemDisabledColor,
      actionSheetItemCancelColor,
      actionSheetItemBorderColor,
      actionSheetItemBorderWidth,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSActionSheetThemeData &&
        other.actionSheetMaxWidth == actionSheetMaxWidth &&
        other.actionSheetMaxHeightRatio == actionSheetMaxHeightRatio &&
        other.actionSheetBorderRadius == actionSheetBorderRadius &&
        other.actionSheetMargin == actionSheetMargin &&
        other.actionSheetBackgroundColor == actionSheetBackgroundColor &&
        other.actionSheetTitleHeight == actionSheetTitleHeight &&
        other.actionSheetTitlePadding == actionSheetTitlePadding &&
        other.actionSheetTitleColor == actionSheetTitleColor &&
        other.actionSheetTitleFontSize == actionSheetTitleFontSize &&
        other.actionSheetItemHeight == actionSheetItemHeight &&
        other.actionSheetItemPadding == actionSheetItemPadding &&
        other.actionSheetItemBackgroundColor ==
            actionSheetItemBackgroundColor &&
        other.actionSheetItemHighlightColor == actionSheetItemHighlightColor &&
        other.actionSheetItemColor == actionSheetItemColor &&
        other.actionSheetItemFontSize == actionSheetItemFontSize &&
        other.actionSheetItemDisabledColor == actionSheetItemDisabledColor &&
        other.actionSheetItemCancelColor == actionSheetItemCancelColor &&
        other.actionSheetItemBorderColor == actionSheetItemBorderColor &&
        other.actionSheetItemBorderWidth == actionSheetItemBorderWidth;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>(
        'actionSheetMaxWidth', actionSheetMaxWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'actionSheetMaxHeightRatio', actionSheetMaxHeightRatio,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'actionSheetBorderRadius', actionSheetBorderRadius,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'actionSheetMargin', actionSheetMargin,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'actionSheetBackgroundColor', actionSheetBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'actionSheetTitleHeight', actionSheetTitleHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'actionSheetTitlePadding', actionSheetTitlePadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'actionSheetTitleColor', actionSheetTitleColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'actionSheetTitleFontSize', actionSheetTitleFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'actionSheetItemHeight', actionSheetItemHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'actionSheetItemPadding', actionSheetItemPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'actionSheetItemBackgroundColor', actionSheetItemBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'actionSheetItemHighlightColor', actionSheetItemHighlightColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'actionSheetItemColor', actionSheetItemColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'actionSheetItemFontSize', actionSheetItemFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'actionSheetItemDisabledColor', actionSheetItemDisabledColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'actionSheetItemCancelColor', actionSheetItemCancelColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'actionSheetItemBorderWidth', actionSheetItemBorderWidth,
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
