import 'package:flutter/cupertino.dart';

///单选框样式
class DSCheckboxTheme {
  ///单选框样式
  DSCheckboxTheme({
    required this.spacing,
    required this.iconSize,
    required this.checkedColor,
    required this.normalColor,
    required this.labelColor,
    required this.labelSize,
    required this.disableColor,
  });

  ///间距
  double? spacing;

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

  /// 复制
  DSCheckboxTheme copyWith({
    double? spacing,
    double? iconSize,
    double? labelSize,
    Color? checkedColor,
    Color? normalColor,
    Color? labelColor,
    Color? disableColor,
  }) {
    return DSCheckboxTheme(
        spacing: spacing ?? this.spacing,
        iconSize: iconSize ?? this.iconSize,
        labelSize: labelSize ?? this.labelSize,
        checkedColor: checkedColor ?? this.checkedColor,
        normalColor: normalColor ?? this.normalColor,
        labelColor: labelColor ?? this.labelColor,
        disableColor: disableColor ?? this.disableColor);
  }

  /// 合并
  DSCheckboxTheme merge(DSCheckboxTheme? other) {
    return copyWith(
      spacing: other?.spacing,
      iconSize: other?.iconSize,
      labelSize: other?.labelSize,
      checkedColor: other?.checkedColor,
      normalColor: other?.normalColor,
      labelColor: other?.labelColor,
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
        "spacing": spacing,
        "iconSize": iconSize,
        "labelSize": labelSize,
        "checkedColor": checkedColor,
        "normalColor": normalColor,
        "labelColor": labelColor,
      };
}
