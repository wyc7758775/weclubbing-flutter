import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../theme/theme_2.dart';

// import '../bubble/bubble.dart';
// import '../button/button.dart';
import '../overlay/overlay.dart';

part 'popover_theme.dart';

part 'popover_action.dart';

/// 方向
enum DSPopoverDirection {
  ///
  top,

  ///
  bottom,

  ///
  left,

  ///
  right,
}

/// 气泡弹框按钮
class DSPopoverButton extends StatelessWidget {
  /// 构造
  const DSPopoverButton({
    Key? key,
    this.direction = DSPopoverDirection.bottom,
    this.popoverBoxShadow,
    this.animationDuration,
    required this.child,
    required this.popoverBuilder,
  }) : super(key: key);

  /// 方向
  final DSPopoverDirection direction;

  /// 阴影
  final List<BoxShadow>? popoverBoxShadow;

  /// 动画时间
  final Duration? animationDuration;

  ///
  final Widget child;

  ///
  final WidgetBuilder popoverBuilder;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => handlePress(context),
      child: child,
    );
  }

  /// 点击
  void handlePress(BuildContext context) {
    final popoverThemeData = DSPopoverTheme.of(context);
    final _popoverConstraints = BoxConstraints.tightFor(
      width: popoverThemeData.popoverActionWidth,
    );
    final box = context.findRenderObject() as RenderBox?;
    final bounds = box != null ? box.semanticBounds : Rect.zero;
    final offset = box == null ? Offset.zero : box.localToGlobal(Offset.zero);
    final attachRect =
        Rect.fromLTWH(offset.dx, offset.dy, bounds.width, bounds.height);
    DSOverlay.showAnimationWidget(
      allowClick: false,
      clickClose: true,
      maskAnimation: DSOverlayFadeAnimation,
      contentAnimation: (controller, cancel, child) {
        final Tween<double> tweenScale = Tween<double>(
          begin: 0.8,
          end: 1,
        );
        final animation =
            CurvedAnimation(parent: controller, curve: Curves.decelerate);
        final animationScale = tweenScale.animate(animation);
        return AnimatedBuilder(
          animation: controller,
          builder: (_, child) {
            return DSPopover(
              constraints: _popoverConstraints,
              arrowWidth: popoverThemeData.popoverArrowWidth ?? 0,
              arrowHeight: popoverThemeData.popoverArrowHeight ?? 0,
              arrowRadius: popoverThemeData.popoverArrowRadius ?? 0,
              backgroundColor:
                  popoverThemeData.popoverBackgroundColor ?? Colors.transparent,
              radius: popoverThemeData.popoverBorderRadius ?? 0,
              attachRect: attachRect,
              animation: animationScale,
              boxShadow: popoverBoxShadow,
              child: child!,
            );
          },
          child: child,
        );
      },
      builder: (_) => popoverBuilder(context),
      animationDuration: animationDuration ?? DSThemeAnimationDuration,
    );
  }
}

/// 气泡弹框按钮
class DSPopover extends StatelessWidget {
  /// 构造
  const DSPopover({
    Key? key,
    this.direction = DSPopoverDirection.bottom,
    required this.constraints,
    required this.arrowWidth,
    required this.arrowHeight,
    required this.arrowRadius,
    required this.backgroundColor,
    required this.radius,
    required this.attachRect,
    required this.animation,
    required this.child,
    this.boxShadow,
  }) : super(key: key);

  ///
  final BoxConstraints constraints;

  ///
  final DSPopoverDirection direction;

  ///
  final double arrowWidth;

  ///
  final double arrowHeight;

  ///
  final double arrowRadius;

  ///
  final Color backgroundColor;

  ///
  final List<BoxShadow>? boxShadow;

  ///
  final double radius;

  ///
  final Animation<double> animation;

  ///
  final Rect attachRect;

  ///
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final _constraints =
        constraints.copyWith(maxHeight: constraints.maxHeight + arrowHeight);
    return _DSPopoverPosition(
      arrowWidth: arrowWidth,
      arrowHeight: arrowHeight,
      arrowRadius: arrowRadius,
      attachRect: attachRect,
      scale: animation,
      constraints: _constraints,
      direction: direction,
      child: _DSPopoverContent(
        arrowWidth: arrowWidth,
        arrowHeight: arrowHeight,
        arrowRadius: arrowRadius,
        attachRect: attachRect,
        scale: animation,
        radius: radius,
        color: backgroundColor,
        boxShadow: boxShadow ?? [],
        direction: direction,
        child: child,
      ),
    );
  }
}

class _DSPopoverPosition extends SingleChildRenderObjectWidget {
  const _DSPopoverPosition({
    this.constraints,
    required this.arrowWidth,
    required this.arrowHeight,
    required this.arrowRadius,
    required this.attachRect,
    required this.scale,
    required this.direction,
    required Widget child,
  }) : super(child: child);

  final BoxConstraints? constraints;
  final double arrowWidth;
  final double arrowHeight;
  final double arrowRadius;
  final Rect attachRect;
  final Animation<double> scale;
  final DSPopoverDirection direction;

  Size getMediaSize(BuildContext context) => MediaQuery.of(context).size;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _DSPopoverPositionRenderObject(
        arrowWidth: arrowWidth,
        arrowHeight: arrowHeight,
        arrowRadius: arrowRadius,
        mediaSize: getMediaSize(context),
        attachRect: attachRect,
        direction: direction,
        constraints: constraints ?? const BoxConstraints(),
      );

  @override
  void updateRenderObject(
      BuildContext context, _DSPopoverPositionRenderObject renderObject) {
    renderObject
      ..arrowWidth = arrowWidth
      ..arrowHeight = arrowHeight
      ..arrowRadius = arrowRadius
      ..mediaSize = getMediaSize(context)
      ..attachRect = attachRect
      ..direction = direction
      ..additionalConstraints = constraints ?? const BoxConstraints();
  }
}

class _DSPopoverPositionRenderObject extends RenderShiftedBox {
  _DSPopoverPositionRenderObject({
    required this.arrowWidth,
    required this.arrowHeight,
    required this.arrowRadius,
    required this.mediaSize,
    required DSPopoverDirection direction,
    required Rect attachRect,
    BoxConstraints constraints = const BoxConstraints(),
    RenderBox? child,
  })  : _direction = direction,
        _attachRect = attachRect,
        _additionalConstraints = constraints,
        super(child);

  double arrowWidth;
  double arrowHeight;
  double arrowRadius;
  Size mediaSize;

  DSPopoverDirection get direction => _direction;
  DSPopoverDirection _direction;

  set direction(DSPopoverDirection value) {
    if (_direction == value) return;
    _direction = value;
    markNeedsLayout();
  }

  Rect get attachRect => _attachRect;
  Rect _attachRect;

  set attachRect(Rect value) {
    if (_attachRect == value) return;
    _attachRect = value;
    markNeedsLayout();
  }

  BoxConstraints get additionalConstraints => _additionalConstraints;
  BoxConstraints _additionalConstraints;

  set additionalConstraints(BoxConstraints value) {
    if (_additionalConstraints == value) return;
    _additionalConstraints = value;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    child!.layout(_additionalConstraints.enforce(constraints),
        parentUsesSize: true);
    size = Size(constraints.maxWidth, constraints.maxHeight);
    final childParentData = child!.parentData! as BoxParentData;
    childParentData.offset = calcOffset(child!.size);
  }

  Offset calcOffset(Size size) {
    final calcDirection = _calcDirection(
        arrowWidth, mediaSize, attachRect, size, direction, constraints);

    if (calcDirection == DSPopoverDirection.top ||
        calcDirection == DSPopoverDirection.bottom) {
      double bodyLeft = 0.0;
      // 上下
      if (attachRect.left > size.width / 2 &&
          constraints.maxWidth - attachRect.right > size.width / 2) {
        // 判断是否可以在中间
        bodyLeft = attachRect.left + attachRect.width / 2 - size.width / 2;
      } else if (attachRect.left < size.width / 2) {
        // 靠左
        bodyLeft = 10.0;
      } else {
        // 靠右
        bodyLeft = constraints.maxWidth - 10.0 - size.width;
      }

      if (calcDirection == DSPopoverDirection.bottom) {
        return Offset(bodyLeft, attachRect.bottom);
      } else {
        return Offset(bodyLeft, attachRect.top - size.height);
      }
    } else {
      double bodyTop = 0.0;
      if (attachRect.top > size.height / 2 &&
          mediaSize.height - attachRect.bottom > size.height / 2) {
        // 判断是否可以在中间
        bodyTop = attachRect.top + attachRect.height / 2 - size.height / 2;
      } else if (attachRect.top < size.height / 2) {
        // 靠左
        bodyTop = 10.0;
      } else {
        // 靠右
        bodyTop = mediaSize.height - 10.0 - size.height;
      }

      if (calcDirection == DSPopoverDirection.right) {
        return Offset(attachRect.right, bodyTop);
      } else {
        return Offset(attachRect.left - size.width, bodyTop);
      }
    }
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<BoxConstraints>(
        'additionalConstraints', additionalConstraints));
  }
}

class _DSPopoverContent extends SingleChildRenderObjectWidget {
  const _DSPopoverContent({
    required this.arrowWidth,
    required this.arrowHeight,
    required this.arrowRadius,
    required this.attachRect,
    required this.color,
    this.boxShadow = const [],
    required this.scale,
    required this.radius,
    required this.direction,
    required Widget child,
  }) : super(child: child);

  final double arrowWidth;
  final double arrowHeight;
  final double arrowRadius;
  final Rect attachRect;
  final Color color;
  final List<BoxShadow> boxShadow;
  final Animation<double> scale;
  final double radius;
  final DSPopoverDirection direction;

  Size getMediaSize(BuildContext context) => MediaQuery.of(context).size;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _DSPopoverContextRenderObject(
        arrowWidth: arrowWidth,
        arrowHeight: arrowHeight,
        arrowRadius: arrowRadius,
        mediaSize: getMediaSize(context),
        attachRect: attachRect,
        color: color,
        boxShadow: boxShadow,
        scale: scale.value,
        direction: direction,
        radius: radius,
      );

  @override
  void updateRenderObject(
      BuildContext context, _DSPopoverContextRenderObject renderObject) {
    renderObject
      ..arrowWidth = arrowWidth
      ..arrowHeight = arrowHeight
      ..arrowRadius = arrowRadius
      ..mediaSize = getMediaSize(context)
      ..attachRect = attachRect
      ..color = color
      ..boxShadow = boxShadow
      ..scale = scale.value
      ..direction = direction
      ..radius = radius;
  }
}

class _DSPopoverContextRenderObject extends RenderShiftedBox {
  double arrowWidth;
  double arrowHeight;
  double arrowRadius;
  Size mediaSize;

  DSPopoverDirection get direction => _direction;
  DSPopoverDirection _direction;

  set direction(DSPopoverDirection value) {
    if (_direction == value) return;
    _direction = value;
    markNeedsLayout();
  }

  Rect get attachRect => _attachRect;
  Rect _attachRect;

  set attachRect(Rect value) {
    if (_attachRect == value) return;
    _attachRect = value;
    markNeedsLayout();
  }

  Color get color => _color;
  Color _color;

  set color(Color value) {
    if (_color == value) return;
    _color = value;
    markNeedsLayout();
  }

  List<BoxShadow> get boxShadow => _boxShadow;
  List<BoxShadow> _boxShadow;

  set boxShadow(List<BoxShadow> value) {
    if (_boxShadow == value) return;
    _boxShadow = value;
    markNeedsLayout();
  }

  double get scale => _scale;
  double _scale;

  set scale(double value) {
    // print('scale:${_scale.value}');
    // if (_scale == value)
    //   return;
    _scale = value;
    markNeedsLayout();
  }

  double get radius => _radius;
  double _radius;

  set radius(double value) {
    if (_radius == value) return;
    _radius = value;
    markNeedsLayout();
  }

  _DSPopoverContextRenderObject({
    required this.arrowWidth,
    required this.arrowHeight,
    required this.arrowRadius,
    required this.mediaSize,
    required Rect attachRect,
    required Color color,
    List<BoxShadow> boxShadow = const [],
    required double scale,
    required double radius,
    required DSPopoverDirection direction,
    RenderBox? child,
  })  : _attachRect = attachRect,
        _color = color,
        _boxShadow = boxShadow,
        _scale = scale,
        _radius = radius,
        _direction = direction,
        super(child);

  @override
  void performLayout() {
    assert(constraints.maxHeight.isFinite);
    BoxConstraints childConstraints;

    if (direction == DSPopoverDirection.top ||
        direction == DSPopoverDirection.bottom) {
      childConstraints =
          BoxConstraints(maxHeight: constraints.maxHeight - arrowHeight)
              .enforce(constraints);
    } else {
      childConstraints =
          BoxConstraints(maxWidth: constraints.maxWidth - arrowHeight)
              .enforce(constraints);
    }

    child!.layout(childConstraints, parentUsesSize: true);

    if (direction == DSPopoverDirection.top ||
        direction == DSPopoverDirection.bottom) {
      size = Size(child!.size.width, child!.size.height + arrowHeight);
    } else {
      size = Size(child!.size.width + arrowHeight, child!.size.height);
    }
    final calcDirection = _calcDirection(
        arrowWidth, mediaSize, attachRect, size, direction, constraints);

    final BoxParentData childParentData = child!.parentData! as BoxParentData;
    if (calcDirection == DSPopoverDirection.bottom) {
      childParentData.offset = Offset(0.0, arrowHeight);
    } else if (calcDirection == DSPopoverDirection.right) {
      childParentData.offset = Offset(arrowHeight, 0.0);
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final transform = Matrix4.identity();
    final calcDirection = _calcDirection(
        arrowHeight, mediaSize, attachRect, size, direction, constraints);

    Rect? arrowRect;
    Offset? translation;
    Rect bodyRect;

    final BoxParentData childParentData = child!.parentData! as BoxParentData;
    bodyRect = childParentData.offset & child!.size;

    final arrowLeft = attachRect.left + // 用于 Top和Bottom
        attachRect.width / 2 -
        arrowWidth / 2 -
        offset.dx;

    final arrowTop = attachRect.top + // 用于 Left和Right
        attachRect.height / 2 -
        arrowWidth / 2 -
        offset.dy;

    switch (calcDirection) {
      case DSPopoverDirection.top:
        arrowRect = Rect.fromLTWH(
            arrowLeft, child!.size.height, arrowWidth, arrowHeight);
        translation = Offset(arrowLeft + arrowWidth / 2, size.height);

        break;
      case DSPopoverDirection.left:
        arrowRect =
            Rect.fromLTWH(child!.size.width, arrowTop, arrowHeight, arrowWidth);
        translation = Offset(size.width, arrowTop + arrowWidth / 2);
        break;
      case DSPopoverDirection.bottom:
        arrowRect = Rect.fromLTWH(arrowLeft, 0, arrowWidth, arrowHeight);
        translation = Offset(arrowLeft + arrowWidth / 2, 0);
        break;
      case DSPopoverDirection.right:
        arrowRect = Rect.fromLTWH(0, arrowTop, arrowHeight, arrowWidth);
        translation = Offset(0, arrowTop + arrowWidth / 2);
        break;
      default:
    }

    transform.translate(translation!.dx, translation.dy);
    transform.scale(scale, scale, 1.0);
    transform.translate(-translation.dx, -translation.dy);

    _paintShadows(
        context, transform, offset, calcDirection, arrowRect!, bodyRect);

    final clipPath = _getClip(calcDirection, arrowRect, bodyRect);
    context.pushClipPath(needsCompositing, offset, offset & size, clipPath,
        (context, offset) {
      context.pushTransform(needsCompositing, offset, transform,
          (context, offset) {
        final Paint backgroundPaint = Paint();
        backgroundPaint.color = color;
        context.canvas.drawRect(offset & size, backgroundPaint);
        super.paint(context, offset);
      });
    });
  }

  void _paintShadows(PaintingContext context, Matrix4 transform, Offset offset,
      DSPopoverDirection direction, Rect arrowRect, Rect bodyRect) {
    for (final BoxShadow boxShadow in boxShadow) {
      final Paint paint = boxShadow.toPaint();
      final _arrowRect = arrowRect
          .shift(offset)
          .shift(boxShadow.offset)
          .inflate(boxShadow.spreadRadius);
      final _bodyRect = bodyRect
          .shift(offset)
          .shift(boxShadow.offset)
          .inflate(boxShadow.spreadRadius);
      final path = _getClip(direction, _arrowRect, _bodyRect);
      context.pushTransform(needsCompositing, offset, transform,
          (context, offset) {
        context.canvas.drawPath(path, paint);
      });
    }
  }

  Path _getClip(DSPopoverDirection direction, Rect arrowRect, Rect bodyRect) {
    final path = Path();

    if (direction == DSPopoverDirection.top) {
      path.moveTo(arrowRect.left, arrowRect.top); //箭头
      path.lineTo(arrowRect.left + arrowRect.width / 2, arrowRect.bottom);
      path.lineTo(arrowRect.right, arrowRect.top);

      path.lineTo(bodyRect.right - radius, bodyRect.bottom); //右下角
      path.conicTo(bodyRect.right, bodyRect.bottom, bodyRect.right,
          bodyRect.bottom - radius, 1.0);

      path.lineTo(bodyRect.right, bodyRect.top + radius); //右上角
      path.conicTo(bodyRect.right, bodyRect.top, bodyRect.right - radius,
          bodyRect.top, 1.0);

      path.lineTo(bodyRect.left + radius, bodyRect.top); //左上角
      path.conicTo(bodyRect.left, bodyRect.top, bodyRect.left,
          bodyRect.top + radius, 1.0);

      path.lineTo(bodyRect.left, bodyRect.bottom - radius); //左下角
      path.conicTo(bodyRect.left, bodyRect.bottom, bodyRect.left + radius,
          bodyRect.bottom, 1.0);
    } else if (direction == DSPopoverDirection.right) {
      path.moveTo(arrowRect.right, arrowRect.top); //箭头
      path.lineTo(arrowRect.left, arrowRect.top + arrowRect.height / 2);
      path.lineTo(arrowRect.right, arrowRect.bottom);

      path.lineTo(bodyRect.left, bodyRect.bottom - radius); //左下角
      path.conicTo(bodyRect.left, bodyRect.bottom, bodyRect.left + radius,
          bodyRect.bottom, 1.0);

      path.lineTo(bodyRect.right - radius, bodyRect.bottom); //右下角
      path.conicTo(bodyRect.right, bodyRect.bottom, bodyRect.right,
          bodyRect.bottom - radius, 1.0);

      path.lineTo(bodyRect.right, bodyRect.top + radius); //右上角
      path.conicTo(bodyRect.right, bodyRect.top, bodyRect.right - radius,
          bodyRect.top, 1.0);

      path.lineTo(bodyRect.left + radius, bodyRect.top); //左上角
      path.conicTo(bodyRect.left, bodyRect.top, bodyRect.left,
          bodyRect.top + radius, 1.0);
    } else if (direction == DSPopoverDirection.left) {
      path.moveTo(arrowRect.left, arrowRect.top); //箭头
      path.lineTo(arrowRect.right, arrowRect.top + arrowRect.height / 2);
      path.lineTo(arrowRect.left, arrowRect.bottom);

      path.lineTo(bodyRect.right, bodyRect.bottom - radius); //右下角
      path.conicTo(bodyRect.right, bodyRect.bottom, bodyRect.right - radius,
          bodyRect.bottom, 1.0);

      path.lineTo(bodyRect.left + radius, bodyRect.bottom); //左下角
      path.conicTo(bodyRect.left, bodyRect.bottom, bodyRect.left,
          bodyRect.bottom - radius, 1.0);

      path.lineTo(bodyRect.left, bodyRect.top + radius); //左上角
      path.conicTo(bodyRect.left, bodyRect.top, bodyRect.left + radius,
          bodyRect.top, 1.0);

      path.lineTo(bodyRect.right - radius, bodyRect.top); //右上角
      path.conicTo(bodyRect.right, bodyRect.top, bodyRect.right,
          bodyRect.top + radius, 1.0);
    } else {
      path.moveTo(arrowRect.left, arrowRect.bottom); //箭头
      path.lineTo(arrowRect.left + arrowRect.width / 2, arrowRect.top);
      path.lineTo(arrowRect.right, arrowRect.bottom);

      path.lineTo(bodyRect.right - radius, bodyRect.top); //右上角
      path.conicTo(bodyRect.right, bodyRect.top, bodyRect.right,
          bodyRect.top + radius, 1.0);

      path.lineTo(bodyRect.right, bodyRect.bottom - radius); //右下角
      path.conicTo(bodyRect.right, bodyRect.bottom, bodyRect.right - radius,
          bodyRect.bottom, 1.0);

      path.lineTo(bodyRect.left + radius, bodyRect.bottom); //左下角
      path.conicTo(bodyRect.left, bodyRect.bottom, bodyRect.left,
          bodyRect.bottom - radius, 1.0);

      path.lineTo(bodyRect.left, bodyRect.top + radius); //左上角
      path.conicTo(bodyRect.left, bodyRect.top, bodyRect.left + radius,
          bodyRect.top, 1.0);
    }
    path.close();
    return path;
  }
}

DSPopoverDirection _calcDirection(
  double arrowHeight,
  Size mediaSize,
  Rect attachRect,
  Size size,
  DSPopoverDirection direction,
  BoxConstraints constraints,
) {
  switch (direction) {
    case DSPopoverDirection.top:
      return (attachRect.top < size.height + arrowHeight)
          ? DSPopoverDirection.bottom
          : DSPopoverDirection.top; // 判断顶部位置够不够
    case DSPopoverDirection.bottom:
      return mediaSize.height > // _ScreenUtil.getInstance().screenHeight >
              attachRect.bottom + size.height + arrowHeight
          ? DSPopoverDirection.bottom
          : DSPopoverDirection.top;
    case DSPopoverDirection.left:
      return (attachRect.left < size.width + arrowHeight)
          ? DSPopoverDirection.right
          : DSPopoverDirection.left; // 判断顶部位置够不够
    case DSPopoverDirection.right:
      return mediaSize.width > // _ScreenUtil.getInstance().screenWidth >
              attachRect.right + size.width + arrowHeight
          ? DSPopoverDirection.right
          : DSPopoverDirection.left;
  }
}
