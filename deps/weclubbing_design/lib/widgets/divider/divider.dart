import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../text/text.dart';

part 'divider_theme.dart';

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
    this.hairline = true,
    this.contentPosition = DSDividerContentPosition.center,
    this.padding,
    this.textStyle,
    this.child,
  }) : super(key: key);

  /// 内容
  final String? text;

  /// 是否使用虚线
  final bool dashed;

  /// 是否使用 0.5px 线
  final bool hairline;

  /// 内容位置
  final DSDividerContentPosition contentPosition;

  /// 内边距
  final EdgeInsetsGeometry? padding;

  /// 文字样式
  final TextStyle? textStyle;

  /// 内容
  final Widget? child;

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
      padding: padding ?? EdgeInsets.zero,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return Row(
            children: <Widget>[
              _buildLine(
                dividerThemeData,
                constraints,
                position: DSDividerContentPosition.left,
              ),
              _buildContentSpace(dividerThemeData),
              if (text != null)
                DSText(data: text, style: _textStyle)
              else
                child ?? const SizedBox.shrink(),
              _buildContentSpace(dividerThemeData),
              _buildLine(
                dividerThemeData,
                constraints,
                position: DSDividerContentPosition.right,
              ),
            ],
          );
        },
      ),
    );
  }

  /// 构建空白区域
  Widget _buildContentSpace(DSDividerThemeData themeData) {
    return SizedBox(
      width: text != null || child != null ? themeData.contentPadding : 0.0,
    );
  }

  /// 构建线条
  Widget _buildLine(
    DSDividerThemeData themeData,
    BoxConstraints constraints, {
    required DSDividerContentPosition position,
  }) {
    final CustomPaint line = CustomPaint(
      painter: _DividerPainter(
        dashed: dashed,
        color: themeData.borderColor ?? Colors.transparent,
        strokeWidth: hairline ? 0.5 : 1.0,
      ),
    );

    if (contentPosition != position) {
      return Expanded(child: line);
    }

    return SizedBox(
      width: constraints.maxWidth *
          ((position == DSDividerContentPosition.left
                  ? themeData.contentLeftWidthRatio
                  : themeData.contentRightWidthRatio) ??
              0),
      child: line,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
        .add(DiagnosticsProperty<bool>('dashed', dashed, defaultValue: false));
    properties.add(
        DiagnosticsProperty<bool>('hairline', hairline, defaultValue: true));
    properties.add(DiagnosticsProperty<DSDividerContentPosition>(
        'contentPosition', contentPosition,
        defaultValue: DSDividerContentPosition.center));
    properties.add(DiagnosticsProperty<EdgeInsetsGeometry>('padding', padding));
    super.debugFillProperties(properties);
  }
}

/// 分割线绘制工具类
class _DividerPainter extends CustomPainter {
  _DividerPainter({
    this.dashed = false,
    required this.color,
    this.strokeWidth = 1.0,
  })  : _paint = Paint()
          ..color = color
          ..strokeWidth = strokeWidth,
        super();

  /// 虚线样式
  final bool dashed;

  /// 线条颜色
  final Color color;

  /// 线条宽度
  final double strokeWidth;

  /// 分割线的画笔
  final Paint _paint;

  @override
  void paint(Canvas canvas, Size size) {
    final double y = size.height * 0.5;
    if (!dashed) {
      canvas.drawLine(Offset(0.0, y), Offset(size.width, y), _paint);
      return;
    }

    const double dashWith = 3.0;
    final List<Offset> list =
        List<Offset>.filled((size.width / dashWith).floor(), Offset.zero)
            .asMap()
            .keys
            .map((int i) => Offset(i * dashWith, y))
            .toList();
    canvas.drawPoints(PointMode.lines, list, _paint);
  }

  @override
  bool shouldRepaint(_DividerPainter oldDelegate) =>
      dashed != oldDelegate.dashed ||
      color != oldDelegate.color ||
      strokeWidth != oldDelegate.strokeWidth;
}
