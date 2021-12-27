part of 'cell.dart';

/// 单元格主题数据
@immutable
class DSCellThemeData with Diagnosticable {
  /// 构造
  const DSCellThemeData({
    this.cellMinHeight,
    this.cellFontSize,
    this.cellVerticalPadding,
    this.cellHorizontalPadding,
    this.cellTextColor,
    this.cellBackgroundColor,
    this.cellBorderWidth,
    this.cellBorderColor,
    this.cellHighlightColor,
    this.cellLabelColor,
    this.cellLabelFontSize,
    this.cellValueColor,
    this.cellValueFontSize,
    this.cellIconSize,
    this.cellRightIconColor,
    this.cellLeftIconPaddingRight,
    this.cellRightIconPaddingLeft,
    this.cellTitleValueTextSpacer,
  });

  /// 亮色
  const DSCellThemeData.light({
    this.cellMinHeight = 48,
    this.cellFontSize = 16,
    this.cellVerticalPadding = 12,
    this.cellHorizontalPadding = 12,
    this.cellTextColor = const Color(0xFF27292b),
    this.cellBackgroundColor = const Color(0xFFFFFFFF),
    this.cellBorderWidth = 0.5,
    this.cellBorderColor = const Color(0xFFF1F2F5),
    this.cellHighlightColor = const Color(0xFFF1F2F5),
    this.cellLabelColor = const Color(0xFF858C96),
    this.cellLabelFontSize = 12,
    this.cellValueColor = const Color(0xFF858C96),
    this.cellValueFontSize = 14,
    this.cellIconSize = 12,
    this.cellRightIconColor = const Color(0xFF27292b),
    this.cellLeftIconPaddingRight = 8,
    this.cellRightIconPaddingLeft = 4,
    this.cellTitleValueTextSpacer = 8,
  });

  /// 暗色
  const DSCellThemeData.dark({
    this.cellMinHeight = 48,
    this.cellFontSize = 16,
    this.cellVerticalPadding = 12,
    this.cellHorizontalPadding = 12,
    this.cellTextColor = const Color(0xFF27292b),
    this.cellBackgroundColor = const Color(0xFFFFFFFF),
    this.cellBorderWidth = 0.5,
    this.cellBorderColor = const Color(0xFFF1F2F5),
    this.cellHighlightColor = const Color(0xFFF1F2F5),
    this.cellLabelColor = const Color(0xFF858C96),
    this.cellLabelFontSize = 12,
    this.cellValueColor = const Color(0xFF858C96),
    this.cellValueFontSize = 14,
    this.cellIconSize = 12,
    this.cellRightIconColor = const Color(0xFF27292b),
    this.cellLeftIconPaddingRight = 8,
    this.cellRightIconPaddingLeft = 4,
    this.cellTitleValueTextSpacer = 8,
  });

  /// 最小高度
  final double? cellMinHeight;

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

  /// 边框宽度
  final double? cellBorderWidth;

  /// 边框颜色
  final Color? cellBorderColor;

  /// 点击长按背景颜色
  final Color? cellHighlightColor;

  /// 描述信息字体颜色
  final Color? cellLabelColor;

  /// 描述信息字体大小
  final double? cellLabelFontSize;

  /// 右侧内容颜色
  final Color? cellValueColor;

  /// 右侧内容字体大小
  final double? cellValueFontSize;

  /// 图标大小
  final double? cellIconSize;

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
    double? cellMinHeight,
    double? cellFontSize,
    double? cellVerticalPadding,
    double? cellHorizontalPadding,
    Color? cellTextColor,
    Color? cellBackgroundColor,
    double? cellBorderWidth,
    Color? cellBorderColor,
    Color? cellHighlightColor,
    Color? cellLabelColor,
    double? cellLabelFontSize,
    Color? cellValueColor,
    double? cellValueFontSize,
    double? cellIconSize,
    Color? cellRightIconColor,
    double? cellLeftIconPaddingRight,
    double? cellRightIconPaddingLeft,
    double? cellTitleValueTextSpacer,
  }) {
    return DSCellThemeData(
      cellMinHeight: cellMinHeight ?? this.cellMinHeight,
      cellFontSize: cellFontSize ?? this.cellFontSize,
      cellVerticalPadding: cellVerticalPadding ?? this.cellVerticalPadding,
      cellHorizontalPadding:
          cellHorizontalPadding ?? this.cellHorizontalPadding,
      cellTextColor: cellTextColor ?? this.cellTextColor,
      cellBackgroundColor: cellBackgroundColor ?? this.cellBackgroundColor,
      cellBorderWidth: cellBorderWidth ?? this.cellBorderWidth,
      cellBorderColor: cellBorderColor ?? this.cellBorderColor,
      cellHighlightColor: cellHighlightColor ?? this.cellHighlightColor,
      cellLabelColor: cellLabelColor ?? this.cellLabelColor,
      cellLabelFontSize: cellLabelFontSize ?? this.cellLabelFontSize,
      cellValueColor: cellValueColor ?? this.cellValueColor,
      cellValueFontSize: cellValueFontSize ?? this.cellValueFontSize,
      cellIconSize: cellIconSize ?? this.cellIconSize,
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
      cellMinHeight: other?.cellMinHeight,
      cellFontSize: other?.cellFontSize,
      cellVerticalPadding: other?.cellVerticalPadding,
      cellHorizontalPadding: other?.cellHorizontalPadding,
      cellTextColor: other?.cellTextColor,
      cellBackgroundColor: other?.cellBackgroundColor,
      cellBorderWidth: other?.cellBorderWidth,
      cellBorderColor: other?.cellBorderColor,
      cellHighlightColor: other?.cellHighlightColor,
      cellLabelColor: other?.cellLabelColor,
      cellLabelFontSize: other?.cellLabelFontSize,
      cellValueColor: other?.cellValueColor,
      cellValueFontSize: other?.cellValueFontSize,
      cellIconSize: other?.cellIconSize,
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
      cellMinHeight: lerpDouble(a?.cellMinHeight, b?.cellMinHeight, t),
      cellFontSize: lerpDouble(a?.cellFontSize, b?.cellFontSize, t),
      cellVerticalPadding:
          lerpDouble(a?.cellVerticalPadding, b?.cellVerticalPadding, t),
      cellHorizontalPadding:
          lerpDouble(a?.cellHorizontalPadding, b?.cellHorizontalPadding, t),
      cellTextColor: Color.lerp(a?.cellTextColor, b?.cellTextColor, t),
      cellBackgroundColor:
          Color.lerp(a?.cellBackgroundColor, b?.cellBackgroundColor, t),
      cellBorderWidth: lerpDouble(a?.cellBorderWidth, b?.cellBorderWidth, t),
      cellBorderColor: Color.lerp(a?.cellBorderColor, b?.cellBorderColor, t),
      cellHighlightColor:
          Color.lerp(a?.cellHighlightColor, b?.cellHighlightColor, t),
      cellLabelColor: Color.lerp(a?.cellLabelColor, b?.cellLabelColor, t),
      cellLabelFontSize:
          lerpDouble(a?.cellLabelFontSize, b?.cellLabelFontSize, t),
      cellValueColor: Color.lerp(a?.cellValueColor, b?.cellValueColor, t),
      cellValueFontSize:
          lerpDouble(a?.cellValueFontSize, b?.cellValueFontSize, t),
      cellIconSize: lerpDouble(a?.cellIconSize, b?.cellIconSize, t),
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
      cellMinHeight,
      cellFontSize,
      cellVerticalPadding,
      cellHorizontalPadding,
      cellTextColor,
      cellBackgroundColor,
      cellBorderWidth,
      cellBorderColor,
      cellHighlightColor,
      cellLabelColor,
      cellLabelFontSize,
      cellValueColor,
      cellValueFontSize,
      cellIconSize,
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
        other.cellMinHeight == cellMinHeight &&
        other.cellFontSize == cellFontSize &&
        other.cellVerticalPadding == cellVerticalPadding &&
        other.cellHorizontalPadding == cellHorizontalPadding &&
        other.cellTextColor == cellTextColor &&
        other.cellBackgroundColor == cellBackgroundColor &&
        other.cellBorderWidth == cellBorderWidth &&
        other.cellBorderColor == cellBorderColor &&
        other.cellHighlightColor == cellHighlightColor &&
        other.cellLabelColor == cellLabelColor &&
        other.cellLabelFontSize == cellLabelFontSize &&
        other.cellValueColor == cellValueColor &&
        other.cellValueFontSize == cellValueFontSize &&
        other.cellIconSize == cellIconSize &&
        other.cellRightIconColor == cellRightIconColor &&
        other.cellLeftIconPaddingRight == cellLeftIconPaddingRight &&
        other.cellRightIconPaddingLeft == cellRightIconPaddingLeft &&
        other.cellTitleValueTextSpacer == cellTitleValueTextSpacer;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>('cellMinHeight', cellMinHeight,
        defaultValue: null));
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
    properties.add(DiagnosticsProperty<double>(
        'cellBorderWidth', cellBorderWidth,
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
    properties.add(DiagnosticsProperty<Color>('cellValueColor', cellValueColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cellValueFontSize', cellValueFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('cellIconSize', cellIconSize,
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
