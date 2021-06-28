import 'dart:math';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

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
    this.stick = false,
    this.isBorderOnTop = true,
    this.alignment,
    this.child,
  }) : super(key: key);

  /// 箭头方向
  final DSBubbleArrow arrow;

  ///
  final bool stick;

  /// 边框是否显示在顶层
  final bool isBorderOnTop;

  /// 内容方向
  final Alignment? alignment;

  /// 子元素
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final bubbleThemeData = DSBubbleTheme.of(context);
    final _color = bubbleThemeData.backgroundColor ?? Colors.transparent;
    final _borderColor = bubbleThemeData.borderColor ?? Colors.transparent;
    final _borderWidth = bubbleThemeData.borderWidth ?? 0;
    final _elevation = bubbleThemeData.elevation ?? 0;
    final _shadowColor = bubbleThemeData.shadowColor ?? Colors.transparent;
    final _margin = bubbleThemeData.margin ?? EdgeInsets.zero;
    final _radius = bubbleThemeData.radius ?? 5;
    final _bubbleClipper = BubbleClipper(
      radius: _radius,
      arrow: arrow,
      arrowWidth: bubbleThemeData.arrowWidth ?? 10,
      arrowHeight: bubbleThemeData.arrowHeight ?? 10,
      arrowOffset: bubbleThemeData.arrowOffset ?? 0,
      arrowRadius: bubbleThemeData.arrowRadius ?? 2,
      padding: bubbleThemeData.padding ?? const EdgeInsets.all(10),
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
    Alignment? _alignment = alignment;
    if (_alignment == null) {
      switch (arrow) {
        case DSBubbleArrow.none:
          _alignment = Alignment.centerLeft;
          break;
        case DSBubbleArrow.leftTop:
          _alignment = Alignment.topLeft;
          break;
        case DSBubbleArrow.leftCenter:
          _alignment = Alignment.centerLeft;
          break;
        case DSBubbleArrow.leftBottom:
          _alignment = Alignment.bottomLeft;
          break;
        case DSBubbleArrow.rightTop:
          _alignment = Alignment.topRight;
          break;
        case DSBubbleArrow.rightCenter:
          _alignment = Alignment.centerRight;
          break;
        case DSBubbleArrow.rightBottom:
          _alignment = Alignment.bottomRight;
          break;
        case DSBubbleArrow.topLeft:
          _alignment = Alignment.topLeft;
          break;
        case DSBubbleArrow.topCenter:
          _alignment = Alignment.topCenter;
          break;
        case DSBubbleArrow.topRight:
          _alignment = Alignment.topRight;
          break;
        case DSBubbleArrow.bottomLeft:
          _alignment = Alignment.bottomLeft;
          break;
        case DSBubbleArrow.bottomCenter:
          _alignment = Alignment.bottomCenter;
          break;
        case DSBubbleArrow.bottomRight:
          _alignment = Alignment.bottomRight;
          break;
      }
    }
    return Container(
      alignment: _alignment,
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
      // ClipPath(
      //   // clipBehavior: Clip.hardEdge,
      //   child: CustomPaint(
      //     painter: _painter,
      //     child: Container(
      //       padding: _bubbleClipper.edgeInsets,
      //       child: child,
      //     ),
      //   ),
      // ),
    );
  }
}
