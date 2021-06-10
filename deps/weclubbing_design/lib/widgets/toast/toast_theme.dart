import 'package:flutter/material.dart';

///单选框样式
class DSToastTheme {
  ///单选框样式
  DSToastTheme({
    required this.labelColor,
    required this.labelSize,
    required this.backgroundColor,
    required this.borderRadius,
    required this.borderColor,
    required this.borderWidth,
    required this.iconSize,
    required this.iconColor,
    required this.progressColor,
    required this.progressWidth,
    required this.minWidth,
    required this.minHeight,
    required this.marginHorizontal,
    required this.paddingHorizontal,
    required this.paddingVertical,
  });

  ///label字体大小
  double? labelSize;

  ///label颜色
  Color? labelColor;

  ///背景颜色
  Color? backgroundColor;

  ///圆角
  double? borderRadius;

  ///边框颜色
  Color? borderColor;

  ///边框粗细
  double? borderWidth;

  ///图标大小
  double? iconSize;

  ///图标颜色
  Color? iconColor;

  ///进度条颜色
  Color? progressColor;

  ///进度条宽
  double? progressWidth;

  ///最小宽
  double? minWidth;

  ///最小高
  double? minHeight;

  ///margin
  double? marginHorizontal;

  ///paddingVertical
  double? paddingVertical;

  ///paddingHorizontal
  double? paddingHorizontal;

  /// 复制
  DSToastTheme copyWith({
    double? labelSize,
    Color? labelColor,
    Color? backgroundColor,
    double? borderRadius,
    Color? borderColor,
    double? borderWidth,
    double? iconSize,
    Color? iconColor,
    Color? progressColor,
    double? progressWidth,
    double? minWidth,
    double? minHeight,
    double? marginHorizontal,
    double? paddingVertical,
    double? paddingHorizontal,
  }) {
    return DSToastTheme(
        labelSize: labelSize ?? this.labelSize,
        labelColor: labelColor ?? this.labelColor,
        backgroundColor: backgroundColor ?? this.backgroundColor,
        borderRadius: borderRadius ?? this.borderRadius,
        borderColor: borderColor ?? this.borderColor,
        borderWidth: borderWidth ?? this.borderWidth,
        iconSize: iconSize ?? this.iconSize,
        iconColor: iconColor ?? this.iconColor,
        progressColor: progressColor ?? this.progressColor,
        progressWidth: progressWidth ?? this.progressWidth,
        minWidth: minWidth ?? this.minWidth,
        minHeight: minHeight ?? this.minHeight,
        marginHorizontal: marginHorizontal ?? this.marginHorizontal,
        paddingVertical: paddingVertical ?? this.paddingVertical,
        paddingHorizontal: paddingHorizontal ?? this.paddingHorizontal);
  }

  /// 合并
  DSToastTheme merge(DSToastTheme? other) {
    return copyWith(
      labelSize: other?.labelSize,
      labelColor: other?.labelColor,
      backgroundColor: other?.backgroundColor,
      borderRadius: other?.borderRadius,
      borderColor: other?.borderColor,
      borderWidth: other?.borderWidth,
      iconSize: other?.iconSize,
      iconColor: other?.iconColor,
      progressColor: other?.progressColor,
      progressWidth: other?.progressWidth,
      minWidth: other?.minWidth,
      minHeight: other?.minHeight,
      marginHorizontal: other?.marginHorizontal,
      paddingVertical: other?.paddingVertical,
      paddingHorizontal: other?.paddingHorizontal,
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
        "labelSize": labelSize,
        "labelColor": labelColor,
        "backgroundColor": backgroundColor,
        "borderRadius": borderRadius,
        "borderColor": borderColor,
        "borderWidth": borderWidth,
        "iconSize": iconSize,
        "iconColor": iconColor,
        "progressColor": progressColor,
        "progressWidth": progressWidth,
        "minWidth": minWidth,
        "minHeight": minHeight,
        "marginHorizontal": marginHorizontal,
        "paddingVertical": paddingVertical,
        "paddingHorizontal": paddingHorizontal,
      };
}
