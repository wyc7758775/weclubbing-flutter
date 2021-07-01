import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

///标签页主题
class DSTabViewThemeData with Diagnosticable {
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

  DSTabViewThemeData(this.indicatorColor, this.indicatorWidth,
      this.indicatorHeight, this.rightText, this.rightColor, this.textFontSize);
}
