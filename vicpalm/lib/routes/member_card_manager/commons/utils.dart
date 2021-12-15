import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 会员卡工具类

/// 根据 [remarks] 返回文字颜色
Color getTextColorByRemarks(BuildContext context, String? remarks) {
  Color _textColor = context.color_white;
  switch (remarks) {
    case 'blue':
    case 'lavender':
    case 'black':
      _textColor = context.color_white;
      break;
    case 'blackGold':
      _textColor = const Color(0xffEDDBB9);
      break;
    case 'golden':
      _textColor = const Color(0xff37424D);
      break;
  }
  return _textColor;
}
