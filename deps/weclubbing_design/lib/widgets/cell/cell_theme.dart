part of 'cell.dart';

/// 单元格主题数据
@immutable
class DSCellThemeData with Diagnosticable {
  /// 构造
  const DSCellThemeData({
    this.cellFontSize,
    this.cellSmallFontSize,
    this.cellVerticalPadding,
    this.cellSmallVerticalPadding,
    this.cellHorizontalPadding,
    this.cellTextColor,
    this.cellBackgroundColor,
    this.cellBorderColor,
    this.cellHighlightColor,
    this.cellLabelColor,
    this.cellLabelFontSize,
    this.cellLabelMarginBottom,
    this.cellValueColor,
    this.cellIconSize,
    this.cellSmallIconSize,
    this.cellRightIconColor,
    this.cellLeftIconPaddingRight,
    this.cellRightIconPaddingLeft,
    this.cellTitleValueTextSpacer,
  });

  /// 亮色
  const DSCellThemeData.light({
    this.cellFontSize = 15,
    this.cellSmallFontSize = 14,
    this.cellVerticalPadding = 12,
    this.cellSmallVerticalPadding = 10,
    this.cellHorizontalPadding = 12,
    this.cellTextColor = const Color(0xFF27292b),
    this.cellBackgroundColor = const Color(0xFFFFFFFF),
    this.cellBorderColor = const Color(0xFFF1F2F5),
    this.cellHighlightColor = const Color(0xFFF1F2F5),
    this.cellLabelColor = const Color(0xFF858C96),
    this.cellLabelFontSize = 12,
    this.cellLabelMarginBottom = 12,
    this.cellValueColor = const Color(0xFF858C96),
    this.cellIconSize = 12,
    this.cellSmallIconSize = 10,
    this.cellRightIconColor = const Color(0xFF27292b),
    this.cellLeftIconPaddingRight = 8,
    this.cellRightIconPaddingLeft = 4,
    this.cellTitleValueTextSpacer = 8,
  });

  /// 暗色
  const DSCellThemeData.dark({
    this.cellFontSize = 15,
    this.cellSmallFontSize = 14,
    this.cellVerticalPadding = 12,
    this.cellSmallVerticalPadding = 10,
    this.cellHorizontalPadding = 12,
    this.cellTextColor = const Color(0xFF27292b),
    this.cellBackgroundColor = const Color(0xFFFFFFFF),
    this.cellBorderColor = const Color(0xFFF1F2F5),
    this.cellHighlightColor = const Color(0xFFF1F2F5),
    this.cellLabelColor = const Color(0xFF858C96),
    this.cellLabelFontSize = 12,
    this.cellLabelMarginBottom = 12,
    this.cellValueColor = const Color(0xFF858C96),
    this.cellIconSize = 12,
    this.cellSmallIconSize = 10,
    this.cellRightIconColor = const Color(0xFF27292b),
    this.cellLeftIconPaddingRight = 8,
    this.cellRightIconPaddingLeft = 4,
    this.cellTitleValueTextSpacer = 8,
  });

  /// 字体大小
  final double? cellFontSize;

  /// 小单元格字体大小
  final double? cellSmallFontSize;

  /// 纵向内边距
  final double? cellVerticalPadding;

  /// 小单元格纵向内边距
  final double? cellSmallVerticalPadding;

  /// 横向内边距
  final double? cellHorizontalPadding;

  /// 字体颜色
  final Color? cellTextColor;

  /// 背景
  final Color? cellBackgroundColor;

  /// 边框颜色
  final Color? cellBorderColor;

  /// 点击长按背景颜色
  final Color? cellHighlightColor;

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

  /// 小单元格图标大小
  final double? cellSmallIconSize;

  /// 右侧图标颜色
  final Color? cellRightIconColor;

  /// 左侧图标右边距
  final double? cellLeftIconPaddingRight;

  /// 右侧图标左边距
  final double? cellRightIconPaddingLeft;

  /// 标题与内容间距
  final double? cellTitleValueTextSpacer;

  /// 复制
  DSCellThemeData copyWith({
    double? cellFontSize,
    double? cellSmallFontSize,
    double? cellVerticalPadding,
    double? cellSmallVerticalPadding,
    double? cellHorizontalPadding,
    Color? cellTextColor,
    Color? cellBackgroundColor,
    Color? cellBorderColor,
    Color? cellHighlightColor,
    Color? cellLabelColor,
    double? cellLabelFontSize,
    double? cellLabelMarginBottom,
    Color? cellValueColor,
    double? cellIconSize,
    double? cellSmallIconSize,
    Color? cellRightIconColor,
    double? cellLeftIconPaddingRight,
    double? cellRightIconPaddingLeft,
    double? cellTitleValueTextSpacer,
  }) {
    return DSCellThemeData(
      cellFontSize: cellFontSize ?? this.cellFontSize,
      cellSmallFontSize: cellSmallFontSize ?? this.cellSmallFontSize,
      cellVerticalPadding: cellVerticalPadding ?? this.cellVerticalPadding,
      cellSmallVerticalPadding:
          cellSmallVerticalPadding ?? this.cellSmallVerticalPadding,
      cellHorizontalPadding:
          cellHorizontalPadding ?? this.cellHorizontalPadding,
      cellTextColor: cellTextColor ?? this.cellTextColor,
      cellBackgroundColor: cellBackgroundColor ?? this.cellBackgroundColor,
      cellBorderColor: cellBorderColor ?? this.cellBorderColor,
      cellHighlightColor: cellHighlightColor ?? this.cellHighlightColor,
      cellLabelColor: cellLabelColor ?? this.cellLabelColor,
      cellLabelFontSize: cellLabelFontSize ?? this.cellLabelFontSize,
      cellLabelMarginBottom:
          cellLabelMarginBottom ?? this.cellLabelMarginBottom,
      cellValueColor: cellValueColor ?? this.cellValueColor,
      cellIconSize: cellIconSize ?? this.cellIconSize,
      cellSmallIconSize: cellSmallIconSize ?? this.cellSmallIconSize,
      cellRightIconColor: cellRightIconColor ?? this.cellRightIconColor,
      cellLeftIconPaddingRight:
          cellLeftIconPaddingRight ?? this.cellLeftIconPaddingRight,
      cellRightIconPaddingLeft:
          cellRightIconPaddingLeft ?? this.cellRightIconPaddingLeft,
      cellTitleValueTextSpacer:
          cellTitleValueTextSpacer ?? this.cellTitleValueTextSpacer,
    );
  }

  /// 合并
  DSCellThemeData merge(DSCellThemeData? other) {
    return copyWith(
      cellFontSize: other?.cellFontSize,
      cellSmallFontSize: other?.cellSmallFontSize,
      cellVerticalPadding: other?.cellVerticalPadding,
      cellSmallVerticalPadding: other?.cellSmallVerticalPadding,
      cellHorizontalPadding: other?.cellHorizontalPadding,
      cellTextColor: other?.cellTextColor,
      cellBackgroundColor: other?.cellBackgroundColor,
      cellBorderColor: other?.cellBorderColor,
      cellHighlightColor: other?.cellHighlightColor,
      cellLabelColor: other?.cellLabelColor,
      cellLabelFontSize: other?.cellLabelFontSize,
      cellLabelMarginBottom: other?.cellLabelMarginBottom,
      cellValueColor: other?.cellValueColor,
      cellIconSize: other?.cellIconSize,
      cellSmallIconSize: other?.cellSmallIconSize,
      cellRightIconColor: other?.cellRightIconColor,
      cellLeftIconPaddingRight: other?.cellLeftIconPaddingRight,
      cellRightIconPaddingLeft: other?.cellRightIconPaddingLeft,
      cellTitleValueTextSpacer: other?.cellTitleValueTextSpacer,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSCellThemeData lerp(
      DSCellThemeData? a, DSCellThemeData? b, double t) {
    return DSCellThemeData(
      cellFontSize: lerpDouble(a?.cellFontSize, b?.cellFontSize, t),
      cellSmallFontSize:
          lerpDouble(a?.cellSmallFontSize, b?.cellSmallFontSize, t),
      cellVerticalPadding:
          lerpDouble(a?.cellVerticalPadding, b?.cellVerticalPadding, t),
      cellSmallVerticalPadding: lerpDouble(
          a?.cellSmallVerticalPadding, b?.cellSmallVerticalPadding, t),
      cellHorizontalPadding:
          lerpDouble(a?.cellHorizontalPadding, b?.cellHorizontalPadding, t),
      cellTextColor: Color.lerp(a?.cellTextColor, b?.cellTextColor, t),
      cellBackgroundColor:
          Color.lerp(a?.cellBackgroundColor, b?.cellBackgroundColor, t),
      cellBorderColor: Color.lerp(a?.cellBorderColor, b?.cellBorderColor, t),
      cellHighlightColor:
          Color.lerp(a?.cellHighlightColor, b?.cellHighlightColor, t),
      cellLabelColor: Color.lerp(a?.cellLabelColor, b?.cellLabelColor, t),
      cellLabelFontSize:
          lerpDouble(a?.cellLabelFontSize, b?.cellLabelFontSize, t),
      cellLabelMarginBottom:
          lerpDouble(a?.cellLabelMarginBottom, b?.cellLabelMarginBottom, t),
      cellValueColor: Color.lerp(a?.cellValueColor, b?.cellValueColor, t),
      cellIconSize: lerpDouble(a?.cellIconSize, b?.cellIconSize, t),
      cellSmallIconSize:
          lerpDouble(a?.cellSmallIconSize, b?.cellSmallIconSize, t),
      cellRightIconColor:
          Color.lerp(a?.cellRightIconColor, b?.cellRightIconColor, t),
      cellLeftIconPaddingRight: lerpDouble(
          a?.cellLeftIconPaddingRight, b?.cellLeftIconPaddingRight, t),
      cellRightIconPaddingLeft: lerpDouble(
          a?.cellRightIconPaddingLeft, b?.cellRightIconPaddingLeft, t),
      cellTitleValueTextSpacer: lerpDouble(
          a?.cellTitleValueTextSpacer, b?.cellTitleValueTextSpacer, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      cellFontSize,
      cellSmallFontSize,
      cellVerticalPadding,
      cellSmallVerticalPadding,
      cellHorizontalPadding,
      cellTextColor,
      cellBackgroundColor,
      cellBorderColor,
      cellHighlightColor,
      cellLabelColor,
      cellLabelFontSize,
      cellLabelMarginBottom,
      cellValueColor,
      cellIconSize,
      cellSmallIconSize,
      cellRightIconColor,
      cellLeftIconPaddingRight,
      cellRightIconPaddingLeft,
      cellTitleValueTextSpacer,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSCellThemeData &&
        other.cellFontSize == cellFontSize &&
        other.cellSmallFontSize == cellSmallFontSize &&
        other.cellVerticalPadding == cellVerticalPadding &&
        other.cellSmallVerticalPadding == cellSmallVerticalPadding &&
        other.cellHorizontalPadding == cellHorizontalPadding &&
        other.cellTextColor == cellTextColor &&
        other.cellBackgroundColor == cellBackgroundColor &&
        other.cellBorderColor == cellBorderColor &&
        other.cellHighlightColor == cellHighlightColor &&
        other.cellLabelColor == cellLabelColor &&
        other.cellLabelFontSize == cellLabelFontSize &&
        other.cellLabelMarginBottom == cellLabelMarginBottom &&
        other.cellValueColor == cellValueColor &&
        other.cellIconSize == cellIconSize &&
        other.cellSmallIconSize == cellSmallIconSize &&
        other.cellRightIconColor == cellRightIconColor &&
        other.cellLeftIconPaddingRight == cellLeftIconPaddingRight &&
        other.cellRightIconPaddingLeft == cellRightIconPaddingLeft &&
        other.cellTitleValueTextSpacer == cellTitleValueTextSpacer;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>('cellFontSize', cellFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellSmallFontSize', cellSmallFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellVerticalPadding', cellVerticalPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellSmallVerticalPadding', cellSmallVerticalPadding,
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
        'cellHighlightColor', cellHighlightColor,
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
    properties.add(DiagnosticsProperty<double>(
        'cellSmallIconSize', cellSmallIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'cellRightIconColor', cellRightIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellLeftIconPaddingRight', cellLeftIconPaddingRight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellRightIconPaddingLeft', cellRightIconPaddingLeft,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellTitleValueTextSpacer', cellTitleValueTextSpacer,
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
