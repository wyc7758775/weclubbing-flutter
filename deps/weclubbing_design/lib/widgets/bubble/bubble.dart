import 'dart:math';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme.dart';

part 'bubble_clipper.dart';
part 'bubble_painter.dart';
part 'bubble_theme.dart';

/// 气泡箭头方向
enum DSBubbleArrow {
  ///
  none,

  ///
  leftTop,

  ///
  leftCenter,

  ///
  leftBottom,

  ///
  rightTop,

  ///
  rightCenter,

  ///
  rightBottom,

  /// TODO
  ///
  topLeft,

  ///
  topCenter,

  ///
  topRight,

  ///
  bottomLeft,

  ///
  bottomCenter,

  ///
  bottomRight,
}

/// 气泡框
class DSBubble extends StatelessWidget {
  /// 构造
  const DSBubble({
    Key? key,
    this.arrow = DSBubbleArrow.none,
    this.isBorderOnTop = true,
    this.alignment,
    this.child,
  }) : super(key: key);

  /// 箭头方向
  final DSBubbleArrow arrow;

  /// 边框是否显示在顶层
  final bool isBorderOnTop;

  /// 内容方向
  final Alignment? alignment;

  /// 子元素
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final bubbleThemeData = DSBubbleTheme.of(context);
    final _color = bubbleThemeData.backgroundColor!;
    final _borderColor = bubbleThemeData.borderColor!;
    final _borderWidth = bubbleThemeData.borderWidth!;
    final _elevation = bubbleThemeData.elevation!;
    final _shadowColor = bubbleThemeData.shadowColor!;
    final _margin = bubbleThemeData.margin!;
    final _radius = bubbleThemeData.radius!;
    final _bubbleClipper = BubbleClipper(
      radius: _radius,
      arrow: arrow,
      arrowWidth: bubbleThemeData.arrowWidth!,
      arrowHeight: bubbleThemeData.arrowHeight!,
      arrowOffset: bubbleThemeData.arrowOffset!,
      arrowRadius: bubbleThemeData.arrowRadius!,
      padding: bubbleThemeData.padding!,
    );
    final _painter = BubblePainter(
      clipper: _bubbleClipper,
      backgroundColor: _color,
      borderColor: _borderColor,
      borderWidth: _borderWidth,
      isBorderOnTop: isBorderOnTop,
      elevation: _elevation,
      shadowColor: _shadowColor,
    );
    return Container(
      alignment: alignment,
      margin: _margin,
      padding: EdgeInsets.all(_borderWidth / 2),
      child: CustomPaint(
        painter: _painter,
        child: Container(
          padding: _bubbleClipper.edgeInsets,
          child: Container(
            clipBehavior: Clip.hardEdge,
            decoration:
                BoxDecoration(borderRadius: BorderRadius.circular(_radius)),
            child: child,
          ),
        ),
      ),
    );
  }
}
