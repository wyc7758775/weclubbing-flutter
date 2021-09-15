part of 'tabs.dart';

/// 标签指示器-线
class DSTabBarLineIndicator extends Decoration {
  /// 构造
  const DSTabBarLineIndicator({
    this.borderSide = const BorderSide(width: 2.0, color: Color(0xFF2E6DFF)),
    this.insets = EdgeInsets.zero,
    this.scrollDirection = Axis.horizontal,
    this.strokeCap = StrokeCap.round,
    this.size,
  });

  ///
  final BorderSide borderSide;

  ///
  final EdgeInsetsGeometry insets;

  ///
  final Axis scrollDirection;

  ///
  final StrokeCap strokeCap;

  ///
  final double? size;

  @override
  Decoration? lerpFrom(Decoration? a, double t) {
    if (a is DSTabBarLineIndicator) {
      return DSTabBarLineIndicator(
        borderSide: BorderSide.lerp(a.borderSide, borderSide, t),
        insets: EdgeInsetsGeometry.lerp(a.insets, insets, t)!,
        scrollDirection: a.scrollDirection,
        size: a.size,
      );
    }
    return super.lerpFrom(a, t);
  }

  @override
  Decoration? lerpTo(Decoration? b, double t) {
    if (b is DSTabBarLineIndicator) {
      return DSTabBarLineIndicator(
        borderSide: BorderSide.lerp(borderSide, b.borderSide, t),
        insets: EdgeInsetsGeometry.lerp(insets, b.insets, t)!,
        scrollDirection: b.scrollDirection,
        size: b.size,
      );
    }
    return super.lerpTo(b, t);
  }

  @override
  _DSTabBarLineIndicatorUnderlinePainter createBoxPainter(
      [VoidCallback? onChanged]) {
    return _DSTabBarLineIndicatorUnderlinePainter(this, onChanged);
  }

  Rect _indicatorRectFor(
      Rect rect, TextDirection textDirection, Axis scrollDirection) {
    final Rect indicator = insets.resolve(textDirection).deflateRect(rect);
    return scrollDirection == Axis.horizontal
        ? Rect.fromLTWH(
            indicator.left + (size != null ? (indicator.width - size!) / 2 : 0),
            indicator.bottom - borderSide.width,
            size ?? indicator.width,
            borderSide.width,
          )
        : Rect.fromLTWH(
            textDirection == TextDirection.rtl
                ? indicator.left
                : indicator.right - borderSide.width,
            indicator.top + (size != null ? (indicator.height - size!) / 2 : 0),
            borderSide.width,
            size ?? indicator.height,
          );
  }

  @override
  Path getClipPath(Rect rect, TextDirection textDirection) {
    return Path()
      ..addRect(_indicatorRectFor(rect, textDirection, scrollDirection));
  }
}

class _DSTabBarLineIndicatorUnderlinePainter extends BoxPainter {
  _DSTabBarLineIndicatorUnderlinePainter(
      this.decoration, VoidCallback? onChanged)
      : super(onChanged);

  final DSTabBarLineIndicator decoration;

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    assert(configuration.size != null);
    final Rect rect = offset & configuration.size!;
    final TextDirection textDirection = configuration.textDirection!;
    final Rect indicator = decoration
        ._indicatorRectFor(rect, textDirection, decoration.scrollDirection)
        .deflate(decoration.borderSide.width / 2.0);
    final Paint paint = decoration.borderSide.toPaint()
      ..strokeCap = decoration.strokeCap;
    switch (decoration.scrollDirection) {
      case Axis.horizontal:
        canvas.drawLine(indicator.bottomLeft, indicator.bottomRight, paint);
        break;
      case Axis.vertical:
        canvas.drawLine(indicator.topRight, indicator.bottomRight, paint);
        break;
      default:
    }
  }
}
