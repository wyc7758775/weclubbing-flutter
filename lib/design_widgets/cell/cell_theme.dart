import 'package:flutter/material.dart';

/// 设计规范-组件规范-单元格规范
class DSCellTheme {
  /// 构造
  DSCellTheme({
    required this.cellFontSize,
    // required this.cellLineHeight,
    required this.cellVerticalPadding,
    required this.cellHorizontalPadding,
    required this.cellTextColor,
    required this.cellBackgroundColor,
    required this.cellBorderColor,
    required this.cellActiveColor,
    // required this.cellRequiredColor,
    required this.cellLabelColor,
    required this.cellLabelFontSize,
    // required this.cellLabelLineHeight,
    required this.cellLabelMarginBottom,
    required this.cellValueColor,
    required this.cellIconSize,
    required this.cellRightIconColor,
    required this.cellLargeVerticalPadding,
    required this.cellLargeTitleFontSize,
    required this.cellLargeLabelFontSize,
  });

  /// 字体大小
  final double cellFontSize;

  /// 字体行高
  // final double cellLineHeight;

  /// 纵向内边距
  final double cellVerticalPadding;

  /// 横向内边距
  final double cellHorizontalPadding;

  /// 字体颜色
  final Color cellTextColor;

  /// 背景
  final Color cellBackgroundColor;

  /// 边框颜色
  final Color cellBorderColor;

  /// 点击长按背景颜色
  final Color cellActiveColor;

  /// 表单星号颜色
  // final Color cellRequiredColor;

  /// 描述信息字体颜色
  final Color cellLabelColor;

  /// 描述信息字体大小
  final double cellLabelFontSize;

  /// 描述信息字体行高
  // final double cellLabelLineHeight;

  /// 描述信息底部距离
  final double cellLabelMarginBottom;

  /// 右侧内容颜色
  final Color cellValueColor;

  /// 图标大小
  final double cellIconSize;

  /// 右侧图标颜色
  final Color cellRightIconColor;

  /// 大单元格纵向内边距
  final double cellLargeVerticalPadding;

  /// 大单元格标题字体大小
  final double cellLargeTitleFontSize;

  /// 大单元格描述信息字体大小
  final double cellLargeLabelFontSize;

  /// 复制
  DSCellTheme copyWith({
    double? cellFontSize,
    // double? cellLineHeight,
    double? cellVerticalPadding,
    double? cellHorizontalPadding,
    Color? cellTextColor,
    Color? cellBackgroundColor,
    Color? cellBorderColor,
    Color? cellActiveColor,
    //  Color? cellRequiredColor,
    Color? cellLabelColor,
    double? cellLabelFontSize,
    // double? cellLabelLineHeight,
    double? cellLabelMarginBottom,
    Color? cellValueColor,
    double? cellIconSize,
    Color? cellRightIconColor,
    double? cellLargeVerticalPadding,
    double? cellLargeTitleFontSize,
    double? cellLargeLabelFontSize,
  }) {
    return DSCellTheme(
      cellFontSize: cellFontSize ?? this.cellFontSize,
      // cellLineHeight: cellLineHeight ?? this.cellLineHeight,
      cellVerticalPadding: cellVerticalPadding ?? this.cellVerticalPadding,
      cellHorizontalPadding:
          cellHorizontalPadding ?? this.cellHorizontalPadding,
      cellTextColor: cellTextColor ?? this.cellTextColor,
      cellBackgroundColor: cellBackgroundColor ?? this.cellBackgroundColor,
      cellBorderColor: cellBorderColor ?? this.cellBorderColor,
      cellActiveColor: cellActiveColor ?? this.cellActiveColor,
      //  cellRequiredColor: cellRequiredColor ?? this.cellRequiredColor,
      cellLabelColor: cellLabelColor ?? this.cellLabelColor,
      cellLabelFontSize: cellLabelFontSize ?? this.cellLabelFontSize,
      // cellLabelLineHeight: cellLabelLineHeight ?? this.cellLabelLineHeight,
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
  DSCellTheme merge(DSCellTheme? other) {
    return copyWith(
      cellFontSize: other?.cellFontSize,
      // cellLineHeight: other?.cellLineHeight,
      cellVerticalPadding: other?.cellVerticalPadding,
      cellHorizontalPadding: other?.cellHorizontalPadding,
      cellTextColor: other?.cellTextColor,
      cellBackgroundColor: other?.cellBackgroundColor,
      cellBorderColor: other?.cellBorderColor,
      cellActiveColor: other?.cellActiveColor,
      //  cellRequiredColor: other?.cellRequiredColor,
      cellLabelColor: other?.cellLabelColor,
      cellLabelFontSize: other?.cellLabelFontSize,
      // cellLabelLineHeight: other?.cellLabelLineHeight,
      cellLabelMarginBottom: other?.cellLabelMarginBottom,
      cellValueColor: other?.cellValueColor,
      cellIconSize: other?.cellIconSize,
      cellRightIconColor: other?.cellRightIconColor,
      cellLargeVerticalPadding: other?.cellLargeVerticalPadding,
      cellLargeTitleFontSize: other?.cellLargeTitleFontSize,
      cellLargeLabelFontSize: other?.cellLargeLabelFontSize,
    );
  }

  /// 属性值
  T? keyValue<T>(String key) {
    final map = toMap();
    if (map.containsKey(key) && map[key] is T) {
      return map[key] as T;
    }
    return null;
  }

  /// 序列化
  Map<String, dynamic> toMap() => <String, dynamic>{
        "cellFontSize": cellFontSize,
        // "cellLineHeight": cellLineHeight,
        "cellVerticalPadding": cellVerticalPadding,
        "cellHorizontalPadding": cellHorizontalPadding,
        "cellTextColor": cellTextColor,
        "cellBackgroundColor": cellBackgroundColor,
        "cellBorderColor": cellBorderColor,
        "cellActiveColor": cellActiveColor,
        // "cellRequiredColor": cellRequiredColor,
        "cellLabelColor": cellLabelColor,
        "cellLabelFontSize": cellLabelFontSize,
        // "cellLabelLineHeight": cellLabelLineHeight,
        "cellLabelMarginTop": cellLabelMarginBottom,
        "cellValueColor": cellValueColor,
        "cellIconSize": cellIconSize,
        "cellRightIconColor": cellRightIconColor,
        "cellLargeVerticalPadding": cellLargeVerticalPadding,
        "cellLargeTitleFontSize": cellLargeTitleFontSize,
        "cellLargeLabelFontSize": cellLargeLabelFontSize,
      };
}
