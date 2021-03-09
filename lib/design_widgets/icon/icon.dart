import 'package:flutter/material.dart' as m;

import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 图标
class Icon extends m.StatelessWidget {
  /// 初始化
  const Icon(
    this.icon, {
    m.Key? key,
    this.dot = false,
    this.badge,
    this.color = m.Colors.black,
    this.size = 16,
    this.semanticLabel,
    this.textDirection = m.TextDirection.rtl,
    this.onPress,
    this.onLongPress,
    this.styles,
  }) : super(key: key);

  /// icon 源数据
  final m.IconData icon;

  /// TODO 是否显示图标右上角小红点
  final bool dot;

  /// TODO 图标右上角徽标的内容
  final String? badge;

  /// 图标颜色
  final m.Color? color;

  /// 图标大小
  final double? size;

  /// 无障碍
  final String? semanticLabel;

  /// 方向
  final m.TextDirection? textDirection;

  /// 点击回调
  final m.VoidCallback? onPress;

  /// 长按回调
  final m.VoidCallback? onLongPress;

  /// 样式
  final ViewStyles? styles;

  /// 构建渲染
  @override
  m.Widget build(m.BuildContext context) {
    final iconElement = m.Icon(
      icon,
      size: size,
      color: color,
      semanticLabel: semanticLabel,
      textDirection: textDirection,
    );
    if (onPress != null || onLongPress != null) {
      return Touchable(styles: styles, child: iconElement);
    }
    return View(styles: styles, children: [iconElement]);
  }
}
