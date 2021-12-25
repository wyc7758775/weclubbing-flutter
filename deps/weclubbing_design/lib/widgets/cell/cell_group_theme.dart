part of 'cell_group.dart';

/// 单元格组主题数据
@immutable
class DSCellGroupThemeData with Diagnosticable {
  /// 构造
  const DSCellGroupThemeData({
    this.cellGroupBackgroundColor,
    this.cellGroupBorderWidth,
    this.cellGroupBorderColor,
    this.cellGroupTitleColor,
    this.cellGroupTitleVerticalPadding,
    this.cellGroupTitleHorizontalPadding,
    this.cellGroupTitleFontSize,
  });

  /// 亮色
  const DSCellGroupThemeData.light({
    this.cellGroupBackgroundColor = const Color(0xFFFFFFFF),
    this.cellGroupBorderWidth = 0.5,
    this.cellGroupBorderColor = const Color(0xFFF1F2F5),
    this.cellGroupTitleColor = const Color(0xFF27292b),
    this.cellGroupTitleVerticalPadding = 12,
    this.cellGroupTitleHorizontalPadding = 12,
    this.cellGroupTitleFontSize = 16,
  });

  /// 暗色
  const DSCellGroupThemeData.dark({
    this.cellGroupBackgroundColor = const Color(0xFFFFFFFF),
    this.cellGroupBorderWidth = 0.5,
    this.cellGroupBorderColor = const Color(0xFFF1F2F5),
    this.cellGroupTitleColor = const Color(0xFF27292b),
    this.cellGroupTitleVerticalPadding = 12,
    this.cellGroupTitleHorizontalPadding = 12,
    this.cellGroupTitleFontSize = 16,
  });

  /// 背景颜色
  final Color? cellGroupBackgroundColor;

  /// 边框宽度
  final double? cellGroupBorderWidth;

  /// 边框颜色
  final Color? cellGroupBorderColor;

  /// 标题字体颜色
  final Color? cellGroupTitleColor;

  /// 标题纵向内边距
  final double? cellGroupTitleVerticalPadding;

  /// 标题横向内边距
  final double? cellGroupTitleHorizontalPadding;

  /// 标题字体大小
  final double? cellGroupTitleFontSize;

  /// 复制
  DSCellGroupThemeData copyWith({
    Color? cellGroupBackgroundColor,
    double? cellGroupBorderWidth,
    Color? cellGroupBorderColor,
    Color? cellGroupTitleColor,
    double? cellGroupTitleVerticalPadding,
    double? cellGroupTitleHorizontalPadding,
    double? cellGroupTitleFontSize,
  }) {
    return DSCellGroupThemeData(
      cellGroupBackgroundColor:
          cellGroupBackgroundColor ?? this.cellGroupBackgroundColor,
      cellGroupBorderWidth: cellGroupBorderWidth ?? this.cellGroupBorderWidth,
      cellGroupBorderColor: cellGroupBorderColor ?? this.cellGroupBorderColor,
      cellGroupTitleColor: cellGroupTitleColor ?? this.cellGroupTitleColor,
      cellGroupTitleVerticalPadding:
          cellGroupTitleVerticalPadding ?? this.cellGroupTitleVerticalPadding,
      cellGroupTitleHorizontalPadding: cellGroupTitleHorizontalPadding ??
          this.cellGroupTitleHorizontalPadding,
      cellGroupTitleFontSize:
          cellGroupTitleFontSize ?? this.cellGroupTitleFontSize,
    );
  }

  /// 合并
  DSCellGroupThemeData merge(DSCellGroupThemeData? other) {
    return copyWith(
      cellGroupBackgroundColor: other?.cellGroupBackgroundColor,
      cellGroupBorderWidth: other?.cellGroupBorderWidth,
      cellGroupBorderColor: other?.cellGroupBorderColor,
      cellGroupTitleColor: other?.cellGroupTitleColor,
      cellGroupTitleVerticalPadding: other?.cellGroupTitleVerticalPadding,
      cellGroupTitleHorizontalPadding: other?.cellGroupTitleHorizontalPadding,
      cellGroupTitleFontSize: other?.cellGroupTitleFontSize,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSCellGroupThemeData lerp(
      DSCellGroupThemeData? a, DSCellGroupThemeData? b, double t) {
    return DSCellGroupThemeData(
      cellGroupBackgroundColor: Color.lerp(
          a?.cellGroupBackgroundColor, b?.cellGroupBackgroundColor, t),
      cellGroupBorderWidth:
          lerpDouble(a?.cellGroupBorderWidth, b?.cellGroupBorderWidth, t),
      cellGroupBorderColor:
          Color.lerp(a?.cellGroupBorderColor, b?.cellGroupBorderColor, t),
      cellGroupTitleColor:
          Color.lerp(a?.cellGroupTitleColor, b?.cellGroupTitleColor, t),
      cellGroupTitleVerticalPadding: lerpDouble(
          a?.cellGroupTitleVerticalPadding,
          b?.cellGroupTitleVerticalPadding,
          t),
      cellGroupTitleHorizontalPadding: lerpDouble(
          a?.cellGroupTitleHorizontalPadding,
          b?.cellGroupTitleHorizontalPadding,
          t),
      cellGroupTitleFontSize:
          lerpDouble(a?.cellGroupTitleFontSize, b?.cellGroupTitleFontSize, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      cellGroupBackgroundColor,
      cellGroupBorderWidth,
      cellGroupBorderColor,
      cellGroupTitleColor,
      cellGroupTitleVerticalPadding,
      cellGroupTitleHorizontalPadding,
      cellGroupTitleFontSize,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSCellGroupThemeData &&
        other.cellGroupBackgroundColor == cellGroupBackgroundColor &&
        other.cellGroupBorderWidth == cellGroupBorderWidth &&
        other.cellGroupBorderColor == cellGroupBorderColor &&
        other.cellGroupTitleColor == cellGroupTitleColor &&
        other.cellGroupTitleVerticalPadding == cellGroupTitleVerticalPadding &&
        other.cellGroupTitleHorizontalPadding ==
            cellGroupTitleHorizontalPadding &&
        other.cellGroupTitleFontSize == cellGroupTitleFontSize;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Color>(
        'cellGroupBackgroundColor', cellGroupBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellGroupBorderWidth', cellGroupBorderWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'cellGroupBorderColor', cellGroupBorderColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'cellGroupTitleColor', cellGroupTitleColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellGroupTitleVerticalPadding', cellGroupTitleVerticalPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellGroupTitleHorizontalPadding', cellGroupTitleHorizontalPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellGroupTitleFontSize', cellGroupTitleFontSize,
        defaultValue: null));
  }
}

/// 单元格组主题
class DSCellGroupTheme extends InheritedTheme {
  /// 构造
  const DSCellGroupTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSCellGroupThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSCellGroupTheme.of(context).merge(data);
        return DSCellGroupTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSCellGroupThemeData data;

  /// 上下文主题数据
  static DSCellGroupThemeData of(BuildContext context) {
    final DSCellGroupTheme? cellGroupTheme =
        context.dependOnInheritedWidgetOfExactType<DSCellGroupTheme>();
    return cellGroupTheme?.data ?? DSTheme.of(context).cellGroupThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSCellGroupTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSCellGroupTheme oldWidget) => data != oldWidget.data;
}
