import 'package:flutter/material.dart';

/// 折叠面板主题
class DSCollapseTheme {
  /// 标题文字大小
  double? titleSize;

  /// 标题颜色
  Color? titleColor;

  /// value文字大小
  double? valueSize;

  /// value颜色
  Color? valueColor;

  /// 副标题颜色
  double? subTitleSize;

  /// 副标题文字大小
  Color? subTitleColor;

  /// 描述文字大小
  double? valueDescribeSize;

  /// 描述颜色
  Color? valueDescribeColor;

  /// 折叠板最小高
  double? minHeight;

  /// 图标大小
  double? iconSize;

  /// 图标颜色
  Color? iconColor;

  /// 背景颜色
  Color? backgroundColor;

  /// 禁用颜色
  Color? disableColor;

  /// 横向边距
  double? paddingHorizontal;

  /// 底部边框大小
  double? bottomBorderSize;

  /// 底部边框颜色
  Color? bottomBorderColor;

  /// 主题
  DSCollapseTheme({
    required this.titleSize,
    required this.titleColor,
    required this.valueColor,
    required this.subTitleColor,
    required this.subTitleSize,
    required this.valueDescribeColor,
    required this.valueDescribeSize,
    required this.valueSize,
    required this.minHeight,
    required this.backgroundColor,
    required this.iconSize,
    required this.iconColor,
    required this.disableColor,
    required this.paddingHorizontal,
    required this.bottomBorderColor,
    required this.bottomBorderSize,
  });

  /// 复制
  DSCollapseTheme copyWith({
    double? titleSize,
    Color? titleColor,
    double? valueSize,
    Color? valueColor,
    double? subTitleSize,
    Color? subTitleColor,
    double? valueDescribeSize,
    Color? valueDescribeColor,
    double? minHeight,
    double? iconSize,
    Color? iconColor,
    Color? backgroundColor,
    Color? disableColor,
    double? paddingHorizontal,
    double? bottomBorderSize,
    Color? bottomBorderColor,
  }) {
    return DSCollapseTheme(
      titleSize: titleSize ?? this.titleSize,
      titleColor: titleColor ?? this.titleColor,
      valueSize: valueSize ?? this.valueSize,
      valueColor: valueColor ?? this.valueColor,
      subTitleSize: subTitleSize ?? this.subTitleSize,
      subTitleColor: subTitleColor ?? this.subTitleColor,
      valueDescribeSize: valueDescribeSize ?? this.valueDescribeSize,
      valueDescribeColor: valueDescribeColor ?? this.valueDescribeColor,
      minHeight: minHeight ?? this.minHeight,
      iconSize: iconSize ?? this.iconSize,
      iconColor: iconColor ?? this.iconColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      disableColor: disableColor ?? this.disableColor,
      paddingHorizontal: paddingHorizontal ?? this.paddingHorizontal,
      bottomBorderSize: bottomBorderSize ?? this.bottomBorderSize,
      bottomBorderColor: bottomBorderColor ?? this.bottomBorderColor,
    );
  }

  /// 合并
  DSCollapseTheme merge(DSCollapseTheme? other) {
    return copyWith(
      titleSize: other?.titleSize,
      titleColor: other?.titleColor,
      valueSize: other?.valueSize,
      valueColor: other?.valueColor,
      subTitleSize: other?.subTitleSize,
      subTitleColor: other?.subTitleColor,
      valueDescribeSize: other?.valueDescribeSize,
      valueDescribeColor: other?.valueDescribeColor,
      minHeight: other?.minHeight,
      iconSize: other?.iconSize,
      iconColor: other?.iconColor,
      backgroundColor: other?.backgroundColor,
      disableColor: other?.disableColor,
      paddingHorizontal: other?.paddingHorizontal,
      bottomBorderSize: other?.bottomBorderSize,
      bottomBorderColor: other?.bottomBorderColor,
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
        "titleSize": titleSize,
        "titleColor": titleColor,
        "valueSize": valueSize,
        "valueColor": valueColor,
        "subTitleSize": subTitleSize,
        "subTitleColor": subTitleColor,
        "valueDescribeSize": valueDescribeSize,
        "valueDescribeColor": valueDescribeColor,
        "minHeight": minHeight,
        "iconSize": iconSize,
        "iconColor": iconColor,
        "backgroundColor": backgroundColor,
        "disableColor": disableColor,
        "paddingHorizontal": paddingHorizontal,
        "bottomBorderSize": bottomBorderSize,
        "bottomBorderColor": bottomBorderColor,
      };
}
