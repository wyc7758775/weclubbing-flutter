import 'package:flutter/material.dart';

/// 设计规范-组件规范-滑块规范
class DSDialogTheme {
  /// 构造
  DSDialogTheme({
    required this.titleColor,
    required this.titleSize,
    required this.messageColor,
    required this.messageSize,
    required this.cancelTitleColor,
    required this.cancelTitleSize,
    required this.confirmTitleColor,
    required this.confirmTitleSize,
    required this.backgroundColor,
    required this.borderRadius,
    required this.padding,
    required this.width,
  });

  /// 标题颜色
  Color? titleColor;

  /// 标题大小
  double? titleSize;

  /// 文字颜色
  Color? messageColor;

  /// 文字大小
  double? messageSize;

  /// 取消文字颜色
  Color? cancelTitleColor;

  /// 取消标题大小
  double? cancelTitleSize;

  /// 确认文字颜色
  Color? confirmTitleColor;

  /// 确认标题大小
  double? confirmTitleSize;

  /// 背景颜色
  Color? backgroundColor;

  /// 圆角大小
  double? borderRadius;

  /// 对话框宽
  double? width;

  /// 内间距
  double? padding;

  /// 复制
  DSDialogTheme copyWith({
    Color? titleColor,
    double? titleSize,
    Color? messageColor,
    double? messageSize,
    Color? cancelTitleColor,
    double? cancelTitleSize,
    Color? confirmTitleColor,
    double? confirmTitleSize,
    Color? backgroundColor,
    double? borderRadius,
    double? width,
    double? padding,
  }) {
    return DSDialogTheme(
        titleColor: titleColor ?? this.titleColor,
        titleSize: titleSize ?? this.titleSize,
        messageColor: messageColor ?? this.messageColor,
        messageSize: messageSize ?? this.messageSize,
        cancelTitleColor: cancelTitleColor ?? this.cancelTitleColor,
        cancelTitleSize: cancelTitleSize ?? this.cancelTitleSize,
        confirmTitleColor: confirmTitleColor ?? this.confirmTitleColor,
        confirmTitleSize: confirmTitleSize ?? this.confirmTitleSize,
        backgroundColor: backgroundColor ?? this.backgroundColor,
        borderRadius: borderRadius ?? this.borderRadius,
        width: width ?? this.width,
        padding: padding);
  }

  /// 合并
  DSDialogTheme merge(DSDialogTheme? other) {
    return copyWith(
        titleColor: other?.titleColor,
        titleSize: other?.titleSize,
        messageColor: other?.messageColor,
        messageSize: other?.messageSize,
        cancelTitleColor: other?.cancelTitleColor,
        cancelTitleSize: other?.cancelTitleSize,
        confirmTitleColor: other?.confirmTitleColor,
        confirmTitleSize: other?.confirmTitleSize,
        backgroundColor: other?.backgroundColor,
        borderRadius: other?.borderRadius,
        width: other?.width,
        padding: other?.padding);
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
        "titleColor": titleColor,
        "titleSize": titleSize,
        "messageColor": messageColor,
        "messageSize": messageSize,
        "cancelTitleColor": cancelTitleColor,
        "cancelTitleSize": cancelTitleSize,
        "confirmTitleColor": confirmTitleColor,
        "confirmTitleSize": confirmTitleSize,
        "backgroundColor": backgroundColor,
        "borderRadius": borderRadius,
        "width": width,
        "padding": padding
      };
}
