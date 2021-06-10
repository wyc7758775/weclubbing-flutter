import 'package:flutter/material.dart';

/// 设计规范-组件规范-单元格组规范
class DSCellGroupTheme {
  /// 构造
  DSCellGroupTheme({
    required this.cellGroupBackgroundColor,
    required this.cellGroupBorderColor,
    required this.cellGroupTitleColor,
    required this.cellGroupTitleVerticalPadding,
    required this.cellGroupTitleHorizontalPadding,
    required this.cellGroupTitleFontSize,
    // required this.cellGroupTitleLineHeight,
  });

  /// 背景颜色
  final Color cellGroupBackgroundColor;

  /// 边框颜色
  final Color cellGroupBorderColor;

  /// 标题字体颜色
  final Color cellGroupTitleColor;

  /// 标题纵向内边距
  final double cellGroupTitleVerticalPadding;

  /// 标题横向内边距
  final double cellGroupTitleHorizontalPadding;

  /// 标题字体大小
  final double cellGroupTitleFontSize;

  /// 标题字体行高
  // final double cellGroupTitleLineHeight;

  /// 复制
  DSCellGroupTheme copyWith({
    Color? cellGroupBackgroundColor,
    Color? cellGroupBorderColor,
    Color? cellGroupTitleColor,
    double? cellGroupTitleVerticalPadding,
    double? cellGroupTitleHorizontalPadding,
    double? cellGroupTitleFontSize,
    // double? cellGroupTitleLineHeight,
  }) {
    return DSCellGroupTheme(
      cellGroupBackgroundColor:
          cellGroupBackgroundColor ?? this.cellGroupBackgroundColor,
      cellGroupBorderColor: cellGroupBorderColor ?? this.cellGroupBorderColor,
      cellGroupTitleColor: cellGroupTitleColor ?? this.cellGroupTitleColor,
      cellGroupTitleVerticalPadding:
          cellGroupTitleVerticalPadding ?? this.cellGroupTitleVerticalPadding,
      cellGroupTitleHorizontalPadding: cellGroupTitleHorizontalPadding ??
          this.cellGroupTitleHorizontalPadding,
      cellGroupTitleFontSize:
          cellGroupTitleFontSize ?? this.cellGroupTitleFontSize,
      // cellGroupTitleLineHeight:
      //     cellGroupTitleLineHeight ?? this.cellGroupTitleLineHeight,
    );
  }

  /// 合并
  DSCellGroupTheme merge(DSCellGroupTheme? other) {
    return copyWith(
      cellGroupBackgroundColor: other?.cellGroupBackgroundColor,
      cellGroupBorderColor: other?.cellGroupBorderColor,
      cellGroupTitleColor: other?.cellGroupTitleColor,
      cellGroupTitleVerticalPadding: other?.cellGroupTitleVerticalPadding,
      cellGroupTitleHorizontalPadding: other?.cellGroupTitleHorizontalPadding,
      cellGroupTitleFontSize: other?.cellGroupTitleFontSize,
      // cellGroupTitleLineHeight: other?.cellGroupTitleLineHeight,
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
        "cellGroupBackgroundColor": cellGroupBackgroundColor,
        "cellGroupBorderColor": cellGroupBorderColor,
        "cellGroupTitleColor": cellGroupTitleColor,
        "cellGroupTitleVerticalPadding": cellGroupTitleVerticalPadding,
        "cellGroupTitleHorizontalPadding": cellGroupTitleHorizontalPadding,
        "cellGroupTitleFontSize": cellGroupTitleFontSize,
        // "cellGroupTitleLineHeight": cellGroupTitleLineHeight,
      };
}
