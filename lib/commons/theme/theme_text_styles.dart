// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';

/// 设计规范-视觉-字体样式规范
class ThemeTextStyles {
  /// 超大标题
  /// Bold 17pt 26H 600
  final TextStyle t10;

  /// 导航栏的文字
  /// Medium 17pt 26H 500
  final TextStyle t9;

  /// 模块标题
  /// Bold 16pt 24H 600
  final TextStyle t8;

  /// 着重强调文字+列表标题
  /// Medium 16pt 24H 500
  final TextStyle t7;

  /// 小模块标题+正文强调+重点阅读
  /// Bold 14pt 22H 600
  final TextStyle t6;

  /// 正文1 信息较多且需要多呈现时的正文使用
  /// Medium 14pt 22H 500
  final TextStyle t5;

  /// 正文2 信息较多且需要多呈现时的正文使用
  /// Regular 14pt 22H 400
  final TextStyle t4;

  /// 辅助文字1 对主题进行释意的文字+协议条款文字等
  /// Medium 12pt 20H 500
  final TextStyle t3;

  /// 辅助文字2 日期+辅助阅读展示
  /// Medium 11pt 17H 500
  final TextStyle t2;

  /// 辅助文字3 最小阅读文字
  /// Medium 10pt 15H 500
  final TextStyle t1;

  ThemeTextStyles({
    required this.t10,
    required this.t9,
    required this.t8,
    required this.t7,
    required this.t6,
    required this.t5,
    required this.t4,
    required this.t3,
    required this.t2,
    required this.t1,
  });
}
