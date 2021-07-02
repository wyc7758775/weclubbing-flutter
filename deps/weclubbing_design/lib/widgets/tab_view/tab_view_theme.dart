import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

///标签页主题数据
class DSTabViewTheme with Diagnosticable {
  /// 指示器颜色
  final Color? indicatorColor;

  /// 指示器宽度
  final double? indicatorWidth;

  /// 指示器高度
  final double? indicatorHeight;

  /// 右侧文本内容
  final String? rightText;

  /// 右侧文本颜色
  final Color? rightColor;

  /// 右侧文本大小
  final double? textFontSize;

  ///构造
  const DSTabViewTheme(
      {this.indicatorColor,
      this.indicatorWidth,
      this.indicatorHeight,
      this.rightText,
      this.rightColor,
      this.textFontSize});

  ///默认样式
  const DSTabViewTheme.defaults({
    this.indicatorColor = Colors.blue,
    this.indicatorWidth = 50.0,
    this.indicatorHeight = 50.0,
    this.rightText = '',
    this.rightColor = Colors.blue,
    this.textFontSize = 16.0,
  });

  ///拷贝
  DSTabViewTheme copyWith({
    Color? indicatorColor,
    double? indicatorWidth,
    double? indicatorHeight,
    Color? textColor,
    double? textSize,
    String? rightText,
    Color? rightColor,
    double? textFontSize,
  }) {
    return DSTabViewTheme(
      indicatorColor: indicatorColor ?? this.indicatorColor,
      indicatorWidth: indicatorWidth ?? this.indicatorWidth,
      indicatorHeight: indicatorHeight ?? this.indicatorHeight,
      rightText: rightText ?? this.rightText,
      rightColor: rightColor ?? this.rightColor,
      textFontSize: textFontSize ?? this.textFontSize,
    );
  }

  ///合并
  DSTabViewTheme merge(DSTabViewTheme? other) {
    return copyWith(
      indicatorColor: other?.indicatorColor,
      indicatorWidth: other?.indicatorWidth,
      indicatorHeight: other?.indicatorHeight,
      rightText: other?.rightText,
      rightColor: other?.rightColor,
      textFontSize: other?.textFontSize,
    );
  }
}
