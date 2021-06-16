part of 'cell.dart';

/// 单元格主题数据
@immutable
class DSCellThemeData with Diagnosticable {
  /// 构造
  const DSCellThemeData({
    this.cellFontSize,
    this.cellVerticalPadding,
    this.cellHorizontalPadding,
    this.cellTextColor,
    this.cellBackgroundColor,
    this.cellBorderColor,
    this.cellActiveColor,
    this.cellLabelColor,
    this.cellLabelFontSize,
    this.cellLabelMarginBottom,
    this.cellValueColor,
    this.cellIconSize,
    this.cellRightIconColor,
    this.cellLargeVerticalPadding,
    this.cellLargeTitleFontSize,
    this.cellLargeLabelFontSize,
  });

  /// 亮色
  const DSCellThemeData.light({
    this.cellFontSize = 16,
    this.cellVerticalPadding = 12,
    this.cellHorizontalPadding = 12,
    this.cellTextColor = const Color(0xFF000000),
    this.cellBackgroundColor = const Color(0xFFFFFFFF),
    this.cellBorderColor = const Color(0xFFF1F2F5),
    this.cellActiveColor = const Color(0xFF000000),
    this.cellLabelColor = const Color(0xFF000000),
    this.cellLabelFontSize = 14,
    this.cellLabelMarginBottom = 12,
    this.cellValueColor = const Color(0xFF000000),
    this.cellIconSize = 16,
    this.cellRightIconColor = const Color(0xFF000000),
    this.cellLargeVerticalPadding = 12,
    this.cellLargeTitleFontSize = 18,
    this.cellLargeLabelFontSize = 16,
  });

  /// 暗色
  const DSCellThemeData.dark({
    this.cellFontSize = 16,
    this.cellVerticalPadding = 12,
    this.cellHorizontalPadding = 12,
    this.cellTextColor = const Color(0xFF000000),
    this.cellBackgroundColor = const Color(0xFFFFFFFF),
    this.cellBorderColor = const Color(0xFFF1F2F5),
    this.cellActiveColor = const Color(0xFF000000),
    this.cellLabelColor = const Color(0xFF000000),
    this.cellLabelFontSize = 14,
    this.cellLabelMarginBottom = 12,
    this.cellValueColor = const Color(0xFF000000),
    this.cellIconSize = 16,
    this.cellRightIconColor = const Color(0xFF000000),
    this.cellLargeVerticalPadding = 12,
    this.cellLargeTitleFontSize = 18,
    this.cellLargeLabelFontSize = 16,
  });

  /// 字体大小
  final double? cellFontSize;

  /// 纵向内边距
  final double? cellVerticalPadding;

  /// 横向内边距
  final double? cellHorizontalPadding;

  /// 字体颜色
  final Color? cellTextColor;

  /// 背景
  final Color? cellBackgroundColor;

  /// 边框颜色
  final Color? cellBorderColor;

  /// 点击长按背景颜色
  final Color? cellActiveColor;

  /// 描述信息字体颜色
  final Color? cellLabelColor;

  /// 描述信息字体大小
  final double? cellLabelFontSize;

  /// 描述信息底部距离
  final double? cellLabelMarginBottom;

  /// 右侧内容颜色
  final Color? cellValueColor;

  /// 图标大小
  final double? cellIconSize;

  /// 右侧图标颜色
  final Color? cellRightIconColor;

  /// 大单元格纵向内边距
  final double? cellLargeVerticalPadding;

  /// 大单元格标题字体大小
  final double? cellLargeTitleFontSize;

  /// 大单元格描述信息字体大小
  final double? cellLargeLabelFontSize;

  /// 复制
  DSCellThemeData copyWith({
    double? cellFontSize,
    double? cellVerticalPadding,
    double? cellHorizontalPadding,
    Color? cellTextColor,
    Color? cellBackgroundColor,
    Color? cellBorderColor,
    Color? cellActiveColor,
    Color? cellLabelColor,
    double? cellLabelFontSize,
    double? cellLabelMarginBottom,
    Color? cellValueColor,
    double? cellIconSize,
    Color? cellRightIconColor,
    double? cellLargeVerticalPadding,
    double? cellLargeTitleFontSize,
    double? cellLargeLabelFontSize,
  }) {
    return DSCellThemeData(
      cellFontSize: cellFontSize ?? this.cellFontSize,
      cellVerticalPadding: cellVerticalPadding ?? this.cellVerticalPadding,
      cellHorizontalPadding:
          cellHorizontalPadding ?? this.cellHorizontalPadding,
      cellTextColor: cellTextColor ?? this.cellTextColor,
      cellBackgroundColor: cellBackgroundColor ?? this.cellBackgroundColor,
      cellBorderColor: cellBorderColor ?? this.cellBorderColor,
      cellActiveColor: cellActiveColor ?? this.cellActiveColor,
      cellLabelColor: cellLabelColor ?? this.cellLabelColor,
      cellLabelFontSize: cellLabelFontSize ?? this.cellLabelFontSize,
      cellLabelMarginBottom:
          cellLabelMarginBottom ?? this.cellLabelMarginBottom,
      cellValueColor: cellValueColor ?? this.cellValueColor,
      cellIconSize: cellIconSize ?? this.cellIconSize,
      cellRightIconColor: cellRightIconColor ?? this.cellRightIconColor,
      cellLargeVerticalPadding:
          cellLargeVerticalPadding ?? this.cellLargeVerticalPadding,
      cellLargeTitleFontSize:
          cellLargeTitleFontSize ?? this.cellLargeTitleFontSize,
      cellLargeLabelFontSize:
          cellLargeLabelFontSize ?? this.cellLargeLabelFontSize,
    );
  }

  /// 合并
  DSCellThemeData merge(DSCellThemeData? other) {
    return copyWith(
      cellFontSize: other?.cellFontSize,
      cellVerticalPadding: other?.cellVerticalPadding,
      cellHorizontalPadding: other?.cellHorizontalPadding,
      cellTextColor: other?.cellTextColor,
      cellBackgroundColor: other?.cellBackgroundColor,
      cellBorderColor: other?.cellBorderColor,
      cellActiveColor: other?.cellActiveColor,
      cellLabelColor: other?.cellLabelColor,
      cellLabelFontSize: other?.cellLabelFontSize,
      cellLabelMarginBottom: other?.cellLabelMarginBottom,
      cellValueColor: other?.cellValueColor,
      cellIconSize: other?.cellIconSize,
      cellRightIconColor: other?.cellRightIconColor,
      cellLargeVerticalPadding: other?.cellLargeVerticalPadding,
      cellLargeTitleFontSize: other?.cellLargeTitleFontSize,
      cellLargeLabelFontSize: other?.cellLargeLabelFontSize,
    );
  }

  /// 线性插值
  static DSCellThemeData lerp(
      DSCellThemeData? a, DSCellThemeData? b, double t) {
    return DSCellThemeData(
      cellFontSize: lerpDouble(a?.cellFontSize, b?.cellFontSize, t),
      cellVerticalPadding:
          lerpDouble(a?.cellVerticalPadding, b?.cellVerticalPadding, t),
      cellHorizontalPadding:
          lerpDouble(a?.cellHorizontalPadding, b?.cellHorizontalPadding, t),
      cellTextColor: Color.lerp(a?.cellTextColor, b?.cellTextColor, t),
      cellBackgroundColor:
          Color.lerp(a?.cellBackgroundColor, b?.cellBackgroundColor, t),
      cellBorderColor: Color.lerp(a?.cellBorderColor, b?.cellBorderColor, t),
      cellActiveColor: Color.lerp(a?.cellActiveColor, b?.cellActiveColor, t),
      cellLabelColor: Color.lerp(a?.cellLabelColor, b?.cellLabelColor, t),
      cellLabelFontSize:
          lerpDouble(a?.cellLabelFontSize, b?.cellLabelFontSize, t),
      cellLabelMarginBottom:
          lerpDouble(a?.cellLabelMarginBottom, b?.cellLabelMarginBottom, t),
      cellValueColor: Color.lerp(a?.cellValueColor, b?.cellValueColor, t),
      cellIconSize: lerpDouble(a?.cellIconSize, b?.cellIconSize, t),
      cellRightIconColor:
          Color.lerp(a?.cellRightIconColor, b?.cellRightIconColor, t),
      cellLargeVerticalPadding: lerpDouble(
          a?.cellLargeVerticalPadding, b?.cellLargeVerticalPadding, t),
      cellLargeTitleFontSize:
          lerpDouble(a?.cellLargeTitleFontSize, b?.cellLargeTitleFontSize, t),
      cellLargeLabelFontSize:
          lerpDouble(a?.cellLargeLabelFontSize, b?.cellLargeLabelFontSize, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      cellFontSize,
      cellVerticalPadding,
      cellHorizontalPadding,
      cellTextColor,
      cellBackgroundColor,
      cellBorderColor,
      cellActiveColor,
      cellLabelColor,
      cellLabelFontSize,
      cellLabelMarginBottom,
      cellValueColor,
      cellIconSize,
      cellRightIconColor,
      cellLargeVerticalPadding,
      cellLargeTitleFontSize,
      cellLargeLabelFontSize,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSCellThemeData &&
        other.cellFontSize == cellFontSize &&
        other.cellVerticalPadding == cellVerticalPadding &&
        other.cellHorizontalPadding == cellHorizontalPadding &&
        other.cellTextColor == cellTextColor &&
        other.cellBackgroundColor == cellBackgroundColor &&
        other.cellBorderColor == cellBorderColor &&
        other.cellActiveColor == cellActiveColor &&
        other.cellLabelColor == cellLabelColor &&
        other.cellLabelFontSize == cellLabelFontSize &&
        other.cellLabelMarginBottom == cellLabelMarginBottom &&
        other.cellValueColor == cellValueColor &&
        other.cellIconSize == cellIconSize &&
        other.cellRightIconColor == cellRightIconColor &&
        other.cellLargeVerticalPadding == cellLargeVerticalPadding &&
        other.cellLargeTitleFontSize == cellLargeTitleFontSize &&
        other.cellLargeLabelFontSize == cellLargeLabelFontSize;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>('cellFontSize', cellFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellVerticalPadding', cellVerticalPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellHorizontalPadding', cellHorizontalPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('cellTextColor', cellTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'cellBackgroundColor', cellBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'cellBorderColor', cellBorderColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'cellActiveColor', cellActiveColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('cellLabelColor', cellLabelColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellLabelFontSize', cellLabelFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellLabelMarginBottom', cellLabelMarginBottom,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('cellValueColor', cellValueColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('cellIconSize', cellIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'cellRightIconColor', cellRightIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellLargeVerticalPadding', cellLargeVerticalPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellLargeTitleFontSize', cellLargeTitleFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellLargeLabelFontSize', cellLargeLabelFontSize,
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
