import 'dart:math';

import 'package:flutter/material.dart';

import '../design_widgets.dart';

/// 环形进度条
class DSCircleProgress extends StatefulWidget {
  /// 进度值
  double? value;

  /// 组件大小
  double? size;

  /// 环形宽度
  double? strokeWidth;

  /// 进度条方向顺时针
  bool clockwise;

  /// 环形颜色
  Color? color;

  /// 环形颜色，渐变
  List<Color>? colors;

  /// 文字
  String? text;

  /// 样式
  DSCircleProgressStyles? styles;

  DSCircleProgressStyles get _styles => DSCircleProgressStyles();

  ///
  DSCircleProgress({
    this.value,
    this.size,
    this.strokeWidth,
    this.clockwise = true,
    this.color,
    this.colors,
    this.styles,
    this.text,
  });

  @override
  _DSCircleProgressState createState() => _DSCircleProgressState();
}

class _DSCircleProgressState extends State<DSCircleProgress> {
  @override
  Widget build(BuildContext context) {
    final double size = widget.size ?? widget._styles.activeTheme.size!;
    final double radius = size / 2;
    final double strokeWidth = widget.strokeWidth ?? widget._styles.activeTheme.strokeWidth!;

    return Container(
      width: size,
      height: size,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: CustomPaint(
              key: ValueKey(widget.value.toString()),
              painter: _GradientCircularProgressPainter(
                stokeWidth: strokeWidth,
                strokeCapRound: false,
                backgroundColor: Colors.grey,
                value: widget.value,
                total: 2 * pi,
                radius: size / 2,
                clockwise: widget.clockwise,
                colors: widget.colors ?? <Color>[widget.color ?? widget._styles.activeTheme.color!,widget.color ?? widget._styles.activeTheme.color!],
              ),
            ),
          ),
          Positioned(
            left: strokeWidth,
            top: strokeWidth,
            child: DSView(
              styles: widget._styles.getLabelContainerStyles(size,radius,strokeWidth),
              children: [
                DSTextView(
                  text: widget.text ?? "${widget.value! * 100}%",
                  styles: widget._styles.getLabelStyles(),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _GradientCircularProgressPainter extends CustomPainter {
  _GradientCircularProgressPainter({
    this.stokeWidth,
    this.strokeCapRound: false,
    this.backgroundColor = const Color(0xFFEEEEEE),
    this.radius,
    this.total,
    @required this.colors,
    this.stops,
    this.value,
    this.clockwise,
  });

  final double? stokeWidth;
  final bool strokeCapRound;
  final double? value;
  final Color backgroundColor;
  final List<Color>? colors;
  final double? total;
  final double? radius;
  final List<double>? stops;
  final bool? clockwise;

  @override
  void paint(Canvas canvas, Size size) {
    if (radius != null) {
      size = Size.fromRadius(radius!);
    }
    double _offset = stokeWidth! / 2.0;
    double _value = value ?? .0;
    _value = _value.clamp(.0, 1.0) * (total ?? 2 * pi);
    double _start = .0;

    if (strokeCapRound) {
      _start = asin(stokeWidth! / (size.width - stokeWidth!));
    }

    Rect rect = Offset(_offset, _offset) &
        Size(size.width - stokeWidth!, size.height - stokeWidth!);

    var paint = Paint()
      ..strokeCap = strokeCapRound ? StrokeCap.round : StrokeCap.butt
      ..style = PaintingStyle.stroke
      ..isAntiAlias = true
      ..strokeWidth = stokeWidth!;

    if (backgroundColor != Colors.transparent) {
      paint.color = backgroundColor;
      canvas.drawArc(rect, _start, total ?? 2 * pi, false, paint);
    }

    if (_value > 0) {
      paint.shader = SweepGradient(
        startAngle: -pi / 2,
        stops: stops,
        endAngle: _value,
        colors: colors!,
      ).createShader(rect);

      canvas.drawArc(
          rect,
          -pi / 2,
          (clockwise ?? true) ? _value : -_value,
          false,
          paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
