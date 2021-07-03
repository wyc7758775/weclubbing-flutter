import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../text/text.dart';

part 'divider_theme.dart';

/// 分割线方向
enum DSDividerDirection {
  ///
  horizontal,

  ///
  vertical,
}

/// 分割线内容位置
enum DSDividerContentPosition {
  ///
  left,

  ///
  center,

  ///
  right,
}

/// 分割线
class DSDivider extends StatelessWidget {
  /// 构造
  const DSDivider({
    Key? key,
    this.text,
    this.dashed = false,
    this.dashWidth = 2,
    this.dashSpace = 2,
    this.direction = DSDividerDirection.horizontal,
    this.contentPosition = DSDividerContentPosition.center,
    this.textStyle,
    this.child,
  }) : super(key: key);

  /// 内容
  final String? text;

  /// 是否使用虚线
  final bool dashed;

  /// 虚线宽度
  final double dashWidth;

  /// 虚线间隔
  final double dashSpace;

  /// 方向
  final DSDividerDirection direction;

  /// 内容位置
  final DSDividerContentPosition contentPosition;

  /// 文字样式
  final TextStyle? textStyle;

  /// 内容
  final Widget? child;

  /// 是否横向
  bool get isHorizontal => direction == DSDividerDirection.horizontal;

  /// 是否含有内容
  bool get hasContent => text != null || child != null;

  @override
  Widget build(BuildContext context) {
    final DSThemeData themeData = DSTheme.of(context);
    final DSDividerThemeData dividerThemeData = DSDividerTheme.of(context);
    final _textStyle = (themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
          color: dividerThemeData.textColor,
          fontSize: dividerThemeData.fontSize,
        )
        .merge(textStyle);
    return Container(
      margin: dividerThemeData.margin,
      padding: dividerThemeData.padding,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          List<Widget> children = [];
          if (hasContent) {
            children = <Widget>[
              _buildLine(
                dividerThemeData,
                constraints,
                DSDividerContentPosition.left,
              ),
              if (hasContent)
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: dividerThemeData.contentPadding ?? 0),
                  child: text != null
                      ? DSText(data: text, style: _textStyle)
                      : (child ?? const SizedBox.shrink()),
                ),
              _buildLine(
                dividerThemeData,
                constraints,
                DSDividerContentPosition.right,
              ),
            ];
          } else {
            children = <Widget>[
              _buildLine(
                dividerThemeData,
                constraints,
                DSDividerContentPosition.left,
                full: true,
              ),
            ];
          }

          if (isHorizontal) {
            return Row(children: children);
          }
          return Column(children: children);
        },
      ),
    );
  }

  /// 构建线条
  Widget _buildLine(
    DSDividerThemeData themeData,
    BoxConstraints constraints,
    DSDividerContentPosition position, {
    bool full = false,
  }) {
    final CustomPaint line = CustomPaint(
      painter: _DividerPainter(
        isHorizontal: isHorizontal,
        dashed: dashed,
        dashWidth: dashWidth,
        dashSpace: dashSpace,
        color: themeData.borderColor ?? Colors.transparent,
        strokeWidth: themeData.borderWidth ?? 0,
      ),
    );

    if (contentPosition != position) {
      return Expanded(child: line);
    }

    final ratio = full
        ? 1
        : ((position == DSDividerContentPosition.left
                ? themeData.contentLeftWidthRatio
                : themeData.contentRightWidthRatio) ??
            0);
    return SizedBox(
      width: isHorizontal ? constraints.maxWidth * ratio : null,
      height: !isHorizontal ? constraints.maxHeight * ratio : null,
      child: line,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
        .add(DiagnosticsProperty<bool>('dashed', dashed, defaultValue: false));
    properties.add(DiagnosticsProperty<DSDividerContentPosition>(
        'contentPosition', contentPosition,
        defaultValue: DSDividerContentPosition.center));
    super.debugFillProperties(properties);
  }
}

/// 分割线绘制工具类
class _DividerPainter extends CustomPainter {
  _DividerPainter({
    this.isHorizontal = true,
    this.dashed = false,
    required this.color,
    this.strokeWidth = 1.0,
    this.dashWidth = 2.0,
    this.dashSpace = 2.0,
  })  : _paint = Paint()
          ..color = color
          ..strokeWidth = strokeWidth,
        super();

  /// 虚线方向
  final bool isHorizontal;

  /// 虚线样式
  final bool dashed;

  /// 线条颜色
  final Color color;

  /// 线条宽度
  final double strokeWidth;

  /// 虚线宽度
  final double dashWidth;

  /// 虚线间隔
  final double dashSpace;

  /// 分割线的画笔
  final Paint _paint;

  @override
  void paint(Canvas canvas, Size size) {
    final p0 = (isHorizontal ? size.height : size.width) * 0.5;
    final p1 = isHorizontal ? Offset(0.0, p0) : Offset(p0, 0.0);
    final p2 = isHorizontal ? Offset(size.width, p0) : Offset(p0, size.height);
    if (!dashed) {
      canvas.drawLine(p1, p2, _paint);
      return;
    }
    const dashWidth = 20.0;
    double countOffset = 0;
    final fillSize = isHorizontal ? size.width : size.height;
    final fill = (fillSize / (dashWidth + dashSpace)).ceil() * 2;
    final List<Offset> list =
        List<Offset>.filled(fill, Offset.zero).asMap().keys.map((int i) {
      double offset = 0.0;
      if (i % 2 == 0) {
        offset = countOffset;
      } else {
        countOffset += dashWidth;
        offset = countOffset;
        countOffset += dashSpace;
      }
      if (countOffset > fillSize) {
        countOffset = fillSize;
        offset = fillSize;
      }
      return isHorizontal ? Offset(offset, p0) : Offset(p0, offset);
    }).toList();
    canvas.drawPoints(PointMode.lines, list, _paint);
  }

  @override
  bool shouldRepaint(_DividerPainter oldDelegate) =>
      isHorizontal != oldDelegate.isHorizontal ||
      dashed != oldDelegate.dashed ||
      color != oldDelegate.color ||
      strokeWidth != oldDelegate.strokeWidth ||
      dashWidth != oldDelegate.dashWidth ||
      dashSpace != oldDelegate.dashSpace;
}
