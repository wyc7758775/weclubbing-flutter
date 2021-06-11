import 'package:flutter/material.dart';

/// 设计规范-视觉-字体样式规范
class ThemeTextStyles {
  /// 构造
  ThemeTextStyles({
    required this.largeTitle,
    required this.title1,
    required this.title2,
    required this.title3,
    required this.title4,
    required this.title5,
    required this.headline,
    required this.body,
    required this.callout,
    required this.subheadline,
    required this.footnote,
    required this.caption1,
    required this.caption2,
  });

  /// Large Title 超大标题 Bold 18pt 24H 600
  final TextStyle largeTitle;

  /// Title1 标题一 Medium 18pt 24H 500
  final TextStyle title1;

  /// Title2 标题二 Bold 15pt 24H 600
  final TextStyle title2;

  /// Title3 标题三 Medium 15pt 24H 500
  final TextStyle title3;

  /// Title4 标题四 Bold 14pt 24H 600
  final TextStyle title4;

  /// Title5 标题五 Medium 14pt 24H 500
  final TextStyle title5;

  /// Headline Bold 13pt 22H 600
  final TextStyle headline;

  /// Body Medium 13pt 22H 500
  final TextStyle body;

  /// Callout Bold 12pt 20H 600
  final TextStyle callout;

  /// Subheadline Medium 12pt 20H 500
  final TextStyle subheadline;

  /// Footnote Bold 11pt 17H 600
  final TextStyle footnote;

  /// Caption1 Medium 11pt 17H 500
  final TextStyle caption1;

  /// Caption2 Medium 10pt 15H 500
  final TextStyle caption2;
}
