import 'package:flutter/material.dart';

import 'package:weclubbing_design/helpers/extend_theme.dart';

part 'icon_data.dart';

part 'icon_theme.dart';

part 'icons.dart';

/// 图标组件
class DSIcon extends StatelessWidget with ExtendThemeMixin<DSIconTheme> {
  /// 构造
  const DSIcon(
    this.icon, {
    Key? key,
    this.dot = false,
    this.badge,
    this.color,
    this.size,
    this.semanticLabel,
    this.textDirection = TextDirection.rtl,
  }) : super(key: key);

  /// icon 源数据
  final IconData icon;

  /// TODO 是否显示图标右上角小红点
  final bool dot;

  /// TODO 图标右上角徽标的内容
  final String? badge;

  /// 图标颜色
  final Color? color;

  /// 图标大小
  final double? size;

  /// 无障碍
  final String? semanticLabel;

  /// 方向
  final TextDirection textDirection;

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: size ?? componentTheme.iconSize16,
      color: color,
      semanticLabel: semanticLabel,
      textDirection: textDirection,
    );
  }
}
