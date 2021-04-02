import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/view/view_styles_types.dart';

///单选框组样式
class DSCheckboxGroupTheme {
  ///单选框组样式
  DSCheckboxGroupTheme({
    required this.spacing,
    required this.iconSize,
    required this.checkedColor,
    required this.normalColor,
    required this.labelColor,
    required this.labelSize,
    required this.disableColor,
    required this.optionSpacing,
    required this.justify,
  });

  ///间距
  double? spacing;

  ///选项间距
  double? optionSpacing;

  ///icon大小
  double? iconSize;

  ///label字体大小
  double? labelSize;

  ///icon选中颜色
  Color? checkedColor;

  ///icon未选颜色
  Color? normalColor;

  ///label颜色
  Color? labelColor;

  ///禁用颜色
  Color? disableColor;

  ///主轴对齐方式
  DSViewStylesJustifyContent? justify;

  /// 复制
  DSCheckboxGroupTheme copyWith({
    double? spacing,
    double? iconSize,
    double? labelSize,
    Color? checkedColor,
    Color? normalColor,
    Color? labelColor,
    Color? disableColor,
    double? optionSpacing,
    DSViewStylesJustifyContent? justify,
  }) {
    return DSCheckboxGroupTheme(
      spacing: spacing ?? this.spacing,
      iconSize: iconSize ?? this.iconSize,
      labelSize: labelSize ?? this.labelSize,
      checkedColor: checkedColor ?? this.checkedColor,
      normalColor: normalColor ?? this.normalColor,
      labelColor: labelColor ?? this.labelColor,
      disableColor: disableColor ?? this.disableColor,
      optionSpacing: optionSpacing ?? this.optionSpacing,
      justify: justify ?? this.justify,
    );
  }

  /// 合并
  DSCheckboxGroupTheme merge(DSCheckboxGroupTheme? other) {
    return copyWith(
        spacing: other?.spacing,
        iconSize: other?.iconSize,
        labelSize: other?.labelSize,
        checkedColor: other?.checkedColor,
        normalColor: other?.normalColor,
        labelColor: other?.labelColor,
        optionSpacing: other?.optionSpacing,
        justify: other?.justify);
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
        "spacing": spacing,
        "iconSize": iconSize,
        "labelSize": labelSize,
        "checkedColor": checkedColor,
        "normalColor": normalColor,
        "labelColor": labelColor,
      };
}
