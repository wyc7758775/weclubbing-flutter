part of 'bubble.dart';

/// 渲染器
class BubblePainter extends CustomPainter {
  /// 构造
  const BubblePainter({
    required this.clipper,
    required this.backgroundColor,
    required this.borderColor,
    required this.borderWidth,
    required this.elevation,
    required this.shadowColor,
    required this.isBorderOnTop,
  });

  /// 裁剪器
  final CustomClipper<Path> clipper;

  /// 背景颜色
  final Color backgroundColor;

  /// 边框颜色
  final Color borderColor;

  /// 边框宽度
  final double borderWidth;

  /// 阴影
  final double elevation;

  /// 阴影颜色
  final Color shadowColor;

  /// 边框是否在上层
  final bool isBorderOnTop;

  @override
  void paint(Canvas canvas, Size size) {
    final _fillPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.fill;
    final _strokePaint = borderWidth == 0 || borderColor == Colors.transparent
        ? null
        : (Paint()
          ..color = borderColor
          ..strokeWidth = borderWidth
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke);

    final clip = clipper.getClip(size);

    if (elevation != 0.0) {
      canvas.drawShadow(clip, shadowColor, elevation, false);
    }

    if (isBorderOnTop) canvas.drawPath(clip, _fillPaint);

    if (_strokePaint != null) {
      canvas.drawPath(clip, _strokePaint);
    }

    if (!isBorderOnTop) canvas.drawPath(clip, _fillPaint);
  }

  @override
  bool shouldRepaint(covariant BubblePainter oldDelegate) =>
      oldDelegate.clipper != clipper ||
      oldDelegate.backgroundColor != backgroundColor ||
      oldDelegate.borderColor != borderColor ||
      oldDelegate.borderWidth != borderWidth ||
      oldDelegate.elevation != elevation ||
      oldDelegate.shadowColor != shadowColor ||
      oldDelegate.isBorderOnTop != isBorderOnTop;
}
