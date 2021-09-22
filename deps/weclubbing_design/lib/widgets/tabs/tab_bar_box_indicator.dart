part of 'tabs.dart';

const _defaultBorderSide = BorderSide(width: 2.0, color: Color(0xFF2E6DFF));

///
class DSTabBarBoxIndicator extends Decoration {
  ///
  const DSTabBarBoxIndicator({
    this.borderSide = _defaultBorderSide,
    this.boxShadow,
    this.gradient,
    this.backgroundBlendMode,
    this.shape = BoxShape.rectangle,
    this.size,
    this.margin = EdgeInsets.zero,
    this.scrollDirection = Axis.horizontal,
  });

  ///
  DSTabBarBoxIndicator copyWith({
    BorderSide? borderSide,
    List<BoxShadow>? boxShadow,
    Gradient? gradient,
    BlendMode? backgroundBlendMode,
    BoxShape? shape,
    double? size,
    EdgeInsetsGeometry? margin,
    Axis? scrollDirection,
  }) {
    return DSTabBarBoxIndicator(
      borderSide: borderSide ?? this.borderSide,
      boxShadow: boxShadow ?? this.boxShadow,
      gradient: gradient ?? this.gradient,
      backgroundBlendMode: backgroundBlendMode ?? this.backgroundBlendMode,
      shape: shape ?? this.shape,
      size: size ?? this.size,
      margin: margin ?? this.margin,
      scrollDirection: scrollDirection ?? this.scrollDirection,
    );
  }

  ///
  final BorderSide borderSide;

  ///
  final List<BoxShadow>? boxShadow;

  ///
  final Gradient? gradient;

  ///
  final BlendMode? backgroundBlendMode;

  ///
  final BoxShape shape;

  ///
  final double? size;

  ///
  final EdgeInsetsGeometry margin;

  ///
  final Axis scrollDirection;

  Rect _indicatorRectFor(
      Rect rect, TextDirection textDirection, Axis scrollDirection) {
    final Rect indicator = margin.resolve(textDirection).deflateRect(rect);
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

  ///
  DSTabBarBoxIndicator scale(double factor) {
    return DSTabBarBoxIndicator(
      borderSide: borderSide,
      boxShadow: BoxShadow.lerpList(null, boxShadow, factor),
      gradient: gradient?.scale(factor),
      shape: shape,
      size: ui.lerpDouble(null, size, factor),
      margin: EdgeInsetsGeometry.lerp(null, margin, factor) ?? EdgeInsets.zero,
      scrollDirection: scrollDirection,
    );
  }

  @override
  bool get isComplex => boxShadow != null;

  ///
  @override
  DSTabBarBoxIndicator? lerpFrom(Decoration? a, double t) {
    if (a == null) {
      return scale(t);
    }
    if (a is DSTabBarBoxIndicator) {
      return DSTabBarBoxIndicator.lerp(a, this, t);
    }
    return super.lerpFrom(a, t) as DSTabBarBoxIndicator?;
  }

  @override
  DSTabBarBoxIndicator? lerpTo(Decoration? b, double t) {
    if (b == null) {
      return scale(1.0 - t);
    }
    if (b is DSTabBarBoxIndicator) {
      return DSTabBarBoxIndicator.lerp(this, b, t);
    }
    return super.lerpTo(b, t) as DSTabBarBoxIndicator?;
  }

  ///
  static DSTabBarBoxIndicator? lerp(
      DSTabBarBoxIndicator? a, DSTabBarBoxIndicator? b, double t) {
    if (a == null && b == null) {
      return null;
    }
    if (a == null) {
      return b!.scale(t);
    }
    if (b == null) {
      return a.scale(1.0 - t);
    }
    if (t == 0.0) {
      return a;
    }
    if (t == 1.0) {
      return b;
    }
    return DSTabBarBoxIndicator(
      borderSide: BorderSide.lerp(a.borderSide, b.borderSide, t),
      boxShadow: BoxShadow.lerpList(a.boxShadow, b.boxShadow, t),
      gradient: Gradient.lerp(a.gradient, b.gradient, t),
      shape: t < 0.5 ? a.shape : b.shape,
      size: ui.lerpDouble(a.size, b.size, t),
      margin: EdgeInsetsGeometry.lerp(a.margin, b.margin, t) ?? EdgeInsets.zero,
      scrollDirection: t < 0.5 ? a.scrollDirection : b.scrollDirection,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is DSTabBarBoxIndicator &&
        other.borderSide == borderSide &&
        listEquals<BoxShadow>(other.boxShadow, boxShadow) &&
        other.gradient == gradient &&
        other.shape == shape &&
        other.size == size &&
        other.margin == margin &&
        other.scrollDirection == scrollDirection;
  }

  @override
  int get hashCode {
    return hashValues(
      borderSide,
      hashList(boxShadow),
      gradient,
      shape,
      size,
      margin,
      scrollDirection,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..defaultDiagnosticsTreeStyle = DiagnosticsTreeStyle.whitespace
      ..emptyBodyDescription = '<no decorations specified>';

    properties.add(DiagnosticsProperty<BorderSide>('border', borderSide,
        defaultValue: _defaultBorderSide));
    properties.add(IterableProperty<BoxShadow>('boxShadow', boxShadow,
        defaultValue: null, style: DiagnosticsTreeStyle.whitespace));
    properties.add(DiagnosticsProperty<Gradient>('gradient', gradient,
        defaultValue: null));
    properties.add(EnumProperty<BoxShape>('shape', shape,
        defaultValue: BoxShape.rectangle));
    properties.add(DoubleProperty('size', size, defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsetsGeometry>('margin', margin,
        defaultValue: null));
    properties.add(EnumProperty<Axis>('scrollDirection', scrollDirection,
        defaultValue: Axis.horizontal));
  }

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    assert(onChanged != null);
    return _DSTabBarBoxIndicatorPainter(this, onChanged);
  }
}

class _DSTabBarBoxIndicatorPainter extends BoxPainter {
  _DSTabBarBoxIndicatorPainter(this._decoration, VoidCallback? onChanged)
      : super(onChanged);

  final DSTabBarBoxIndicator _decoration;

  Paint? _cachedBackgroundPaint;
  Rect? _rectForCachedBackgroundPaint;

  Paint _getBackgroundPaint(Rect rect, TextDirection? textDirection) {
    assert(
        _decoration.gradient != null || _rectForCachedBackgroundPaint == null);

    if (_cachedBackgroundPaint == null ||
        (_decoration.gradient != null &&
            _rectForCachedBackgroundPaint != rect)) {
      final Paint paint = _decoration.borderSide.toPaint();
      if (_decoration.backgroundBlendMode != null) {
        paint.blendMode = _decoration.backgroundBlendMode!;
      }
      paint.color = _decoration.borderSide.color;
      if (_decoration.gradient != null) {
        paint.shader = _decoration.gradient!
            .createShader(rect, textDirection: textDirection);
        _rectForCachedBackgroundPaint = rect;
      }
      _cachedBackgroundPaint = paint;
    }

    return _cachedBackgroundPaint!;
  }

  void _paintBox(
      Canvas canvas, Rect rect, Paint paint, TextDirection? textDirection) {
    paint.strokeCap = StrokeCap.round;
    switch (_decoration.scrollDirection) {
      case Axis.horizontal:
        canvas.drawLine(rect.bottomLeft, rect.bottomRight, paint);
        break;
      case Axis.vertical:
        canvas.drawLine(rect.topRight, rect.bottomRight, paint);
        break;
      default:
    }
  }

  void _paintShadows(Canvas canvas, Rect rect, TextDirection? textDirection) {
    if (_decoration.boxShadow == null) {
      return;
    }
    for (final BoxShadow boxShadow in _decoration.boxShadow!) {
      final Paint paint = boxShadow.toPaint()
        ..strokeWidth = _decoration.borderSide.width;
      final Rect bounds =
          rect.shift(boxShadow.offset).inflate(boxShadow.spreadRadius);
      _paintBox(canvas, bounds, paint, textDirection);
    }
  }

  void _paintBackgroundColor(
      Canvas canvas, Rect rect, TextDirection? textDirection) {
    _paintBox(
        canvas, rect, _getBackgroundPaint(rect, textDirection), textDirection);
  }

  DecorationImagePainter? _imagePainter;

  @override
  void dispose() {
    _imagePainter?.dispose();
    super.dispose();
  }

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    assert(configuration.size != null);
    final Rect rect = offset & configuration.size!;
    final TextDirection textDirection = configuration.textDirection!;
    final Rect indicator = _decoration
        ._indicatorRectFor(rect, textDirection, _decoration.scrollDirection)
        .deflate(_decoration.borderSide.width / 2.0);

    _paintShadows(canvas, indicator, textDirection);
    _paintBackgroundColor(canvas, indicator, textDirection);
  }

  @override
  String toString() {
    return 'BoxPainter for $_decoration';
  }
}
