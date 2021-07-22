// ignore_for_file: public_member_api_docs
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../theme/theme_2.dart';

import '../button/button.dart';
import '../divider/divider.dart';
import '../icon/icon.dart';
import '../overlay/overlay.dart';
import '../text/text.dart';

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

///
typedef DSPopoverBuilder = Widget Function(
    BuildContext context, VoidCallback show);

/// 气泡弹框按钮
class DSPopoverButton extends StatefulWidget {
  /// 构造
  const DSPopoverButton({
    Key? key,
    this.direction = DSPopoverDirection.bottom,
    this.popoverBoxShadow,
    this.buttonThemeData,
    required this.popoverBuilder,
    this.builder,
    this.activeBuilder,
    this.child,

    /// 请看 [DSOverlay.showAnimationWidget]
    this.animationDuration = DSThemeAnimationDuration,
    this.animationReverseDuration = DSThemeAnimationDuration,
    this.maskAnimation = DSOverlayFadeAnimation,

    /// 请看 [DSOverlay.showEnhancedWidget]
    this.backButtonBehavior,
    this.duration,
    this.maskColor = Colors.transparent,
    this.allowClick = false,
    this.clickClose = true,
    this.crossPage = false,
    this.onlyOne = true,
    this.enableKeyboardSafeArea = false,
    this.ignoreContentClick = false,
    this.onShowStart,
    this.onShow,
    this.onShowEnd,
    this.onCloseStart,
    this.onClose,
    this.onCloseEnd,
  })  : assert(builder != null || child != null),
        super(key: key);

  /// 方向
  final DSPopoverDirection direction;

  /// 阴影
  final List<BoxShadow>? popoverBoxShadow;

  /// 按钮主题
  final DSButtonThemeData? buttonThemeData;

  /// 构建器
  final WidgetBuilder popoverBuilder;

  /// 构建器
  final DSPopoverBuilder? builder;

  /// 构建器
  final DSPopoverBuilder? activeBuilder;

  /// 子元素
  final Widget? child;

  /// 请看 [DSOverlay.showAnimationWidget]
  final Duration animationDuration;
  final Duration animationReverseDuration;
  final DSOverlayAnimation maskAnimation;

  /// 请看 [DSOverlay.showEnhancedWidget]
  final DSOverlayBackButtonBehavior? backButtonBehavior;
  final Duration? duration;
  final Color maskColor;
  final bool allowClick;
  final bool clickClose;
  final bool crossPage;
  final bool onlyOne;
  final bool enableKeyboardSafeArea;
  final bool ignoreContentClick;
  final DSOverlayFutureFunc? onShowStart;
  final DSOverlayFutureFunc? onShow;
  final DSOverlayFutureFunc? onShowEnd;
  final DSOverlayFutureFunc? onCloseStart;
  final DSOverlayFutureFunc? onClose;
  final DSOverlayFutureFunc? onCloseEnd;

  @override
  _DSPopoverButton createState() => _DSPopoverButton();
}

class _DSPopoverButton extends State<DSPopoverButton> {
  /// 键
  static const _groupKey = 'popoverKey';

  /// 是否激活
  bool _active = false;

  /// 活动标记
  int _mark = 0;

  /// 关闭
  DSOverlayFutureFunc? _cancel;

  @override
  Widget build(BuildContext context) {
    void _show() => show(context);
    if (_active && widget.activeBuilder != null) {
      return widget.activeBuilder!(context, _show);
    }
    if (!_active && widget.builder != null) {
      return widget.builder!(context, _show);
    }
    return DSButtonTheme.merge(
      data: widget.buttonThemeData,
      child: DSButton(
        onPress: _show,
        child: widget.child,
      ),
    );
  }

  /// 点击
  void show(BuildContext context) {
    if (_active) {
      if (_cancel != null) {
        _cancel!();
        _cancel = null;
      }
      return;
    }
    _mark += 1;
    final __mark = _mark;
    final popoverThemeData = DSPopoverTheme.of(context);
    final _popoverConstraints = BoxConstraints(
      minWidth: popoverThemeData.popoverActionWidth ?? 0,
      maxWidth: popoverThemeData.popoverMaxWidth ?? double.infinity,
      minHeight: popoverThemeData.popoverActionHeight ?? 0,
      maxHeight: popoverThemeData.popoverMaxHeight ?? double.infinity,
    );
    final box = context.findRenderObject() as RenderBox?;
    final bounds = box == null ? Rect.zero : box.semanticBounds;
    final offset = box == null ? Offset.zero : box.localToGlobal(Offset.zero);
    final attachRect =
        Rect.fromLTWH(offset.dx, offset.dy, bounds.width, bounds.height);
    _cancel = DSOverlay.showAnimationWidget(
      /// 请看 [DSOverlay.showAnimationWidget]
      builder: (_) =>
          DSPopoverScope(cancel: _cancel!, child: widget.popoverBuilder(context)),
      animationDuration: widget.animationDuration,
      animationReverseDuration: widget.animationReverseDuration,
      maskAnimation: widget.maskAnimation,
      contentAnimation: (controller, cancel, child) {
        final Tween<double> tween = Tween<double>(
          begin: 0.8,
          end: 1,
        );
        final animation =
            CurvedAnimation(parent: controller, curve: Curves.decelerate);
        final _animation = tween.animate(animation);
        return AnimatedBuilder(
          animation: controller,
          builder: (_, child) {
            return _DSPopover(
              direction: widget.direction,
              constraints: _popoverConstraints,
              arrowWidth: popoverThemeData.popoverArrowWidth ?? 0,
              arrowHeight: popoverThemeData.popoverArrowHeight ?? 0,
              backgroundColor:
                  popoverThemeData.popoverBackgroundColor ?? Colors.transparent,
              borderRadius: popoverThemeData.popoverBorderRadius ?? 0,
              attachRect: attachRect,
              animation: _animation,
              boxShadow: widget.popoverBoxShadow,
              child: child!,
            );
          },
          child: child,
        );
      },

      /// 请看[DSOverlay.showEnhancedWidget]
      groupKey: _groupKey,
      backButtonBehavior: widget.backButtonBehavior,
      duration: widget.duration,
      maskColor: widget.maskColor,
      allowClick: widget.allowClick,
      clickClose: widget.clickClose,
      crossPage: widget.crossPage,
      onlyOne: widget.onlyOne,
      enableKeyboardSafeArea: widget.enableKeyboardSafeArea,
      ignoreContentClick: widget.ignoreContentClick,
      onShowStart: () async {
        _setActive(value: true, mark: __mark);
        if (widget.onShowStart != null) {
          widget.onShowStart!();
        }
      },
      onShow: widget.onShow,
      onShowEnd: widget.onShowEnd,
      onCloseStart: () async {
        _setActive(value: false, mark: __mark);
        if (widget.onCloseStart != null) {
          widget.onCloseStart!();
        }
      },
      onClose: widget.onClose,
      onCloseEnd: widget.onCloseEnd,
    );
  }

  /// 切换激活状态
  void _setActive({
    required bool value,
    required int mark,
  }) {
    if (_mark != mark) {
      return;
    }
    if (_active != value) {
      setState(() {
        _active = value;
      });
    }
  }
}

/// 气泡弹框
class _DSPopover extends StatelessWidget {
  /// 构造
  const _DSPopover({
    Key? key,
    this.direction = DSPopoverDirection.bottom,
    required this.constraints,
    required this.arrowWidth,
    required this.arrowHeight,
    required this.backgroundColor,
    required this.borderRadius,
    required this.attachRect,
    required this.animation,
    required this.child,
    this.boxShadow,
  }) : super(key: key);

  final BoxConstraints constraints;
  final DSPopoverDirection direction;
  final double arrowWidth;
  final double arrowHeight;
  final Color backgroundColor;
  final List<BoxShadow>? boxShadow;
  final double borderRadius;
  final Animation<double> animation;
  final Rect attachRect;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final _constraints = direction == DSPopoverDirection.left ||
            direction == DSPopoverDirection.right
        ? constraints.copyWith(maxWidth: constraints.maxWidth + arrowWidth)
        : constraints.copyWith(maxHeight: constraints.maxHeight + arrowHeight);
    return _DSPopoverPosition(
      arrowWidth: arrowWidth,
      arrowHeight: arrowHeight,
      attachRect: attachRect,
      // animation: animation,
      constraints: _constraints,
      direction: direction,
      child: _DSPopoverContent(
        arrowWidth: arrowWidth,
        arrowHeight: arrowHeight,
        attachRect: attachRect,
        animation: animation,
        radius: borderRadius,
        color: backgroundColor,
        boxShadow: boxShadow ?? [],
        direction: direction,
        child: child,
      ),
    );
  }
}

/// 气泡弹框位置定位
class _DSPopoverPosition extends SingleChildRenderObjectWidget {
  const _DSPopoverPosition({
    this.constraints,
    required this.arrowWidth,
    required this.arrowHeight,
    required this.attachRect,
    // required this.animation,
    required this.direction,
    required Widget child,
  }) : super(child: child);

  final BoxConstraints? constraints;
  final double arrowWidth;
  final double arrowHeight;
  final Rect attachRect;

  // final Animation<double> animation;
  final DSPopoverDirection direction;

  Size getMediaSize(BuildContext context) => MediaQuery.of(context).size;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _DSPopoverPositionRenderObject(
        arrowWidth: arrowWidth,
        arrowHeight: arrowHeight,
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
      ..mediaSize = getMediaSize(context)
      ..attachRect = attachRect
      ..direction = direction
      ..additionalConstraints = constraints ?? const BoxConstraints();
  }
}

/// 气泡弹框位置定位渲染
class _DSPopoverPositionRenderObject extends RenderShiftedBox {
  _DSPopoverPositionRenderObject({
    required this.arrowWidth,
    required this.arrowHeight,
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
        bodyLeft = arrowWidth;
      } else {
        // 靠右
        bodyLeft = constraints.maxWidth - arrowWidth - size.width;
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
        bodyTop = arrowHeight;
      } else {
        // 靠右
        bodyTop = mediaSize.height - arrowHeight - size.height;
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
    required this.attachRect,
    required this.color,
    this.boxShadow = const [],
    required this.animation,
    required this.radius,
    required this.direction,
    required Widget child,
  }) : super(child: child);

  final double arrowWidth;
  final double arrowHeight;
  final Rect attachRect;
  final Color color;
  final List<BoxShadow> boxShadow;
  final Animation<double> animation;
  final double radius;
  final DSPopoverDirection direction;

  Size getMediaSize(BuildContext context) => MediaQuery.of(context).size;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _DSPopoverContextRenderObject(
        arrowWidth: arrowWidth,
        arrowHeight: arrowHeight,
        mediaSize: getMediaSize(context),
        attachRect: attachRect,
        color: color,
        boxShadow: boxShadow,
        animation: animation.value,
        direction: direction,
        radius: radius,
      );

  @override
  void updateRenderObject(
      BuildContext context, _DSPopoverContextRenderObject renderObject) {
    renderObject
      ..arrowWidth = arrowWidth
      ..arrowHeight = arrowHeight
      ..mediaSize = getMediaSize(context)
      ..attachRect = attachRect
      ..color = color
      ..boxShadow = boxShadow
      ..animation = animation.value
      ..direction = direction
      ..borderRadius = radius;
  }
}

class _DSPopoverContextRenderObject extends RenderShiftedBox {
  _DSPopoverContextRenderObject({
    required this.arrowWidth,
    required this.arrowHeight,
    required this.mediaSize,
    required Rect attachRect,
    required Color color,
    List<BoxShadow> boxShadow = const [],
    required double animation,
    required double radius,
    required DSPopoverDirection direction,
    RenderBox? child,
  })  : _attachRect = attachRect,
        _color = color,
        _boxShadow = boxShadow,
        _animation = animation,
        _borderRadius = radius,
        _direction = direction,
        super(child);

  double arrowWidth;
  double arrowHeight;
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

  double get animation => _animation;
  double _animation;

  set animation(double value) {
    _animation = value;
    markNeedsLayout();
  }

  double get borderRadius => _borderRadius;
  double _borderRadius;

  set borderRadius(double value) {
    if (_borderRadius == value) return;
    _borderRadius = value;
    markNeedsLayout();
  }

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

    late Rect arrowRect;
    late Offset translation;
    late Rect bodyRect;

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

    transform
      ..translate(translation.dx, translation.dy)
      ..scale(animation, animation, animation)
      ..translate(-translation.dx, -translation.dy);

    _paintShadows(
        context, transform, offset, calcDirection, arrowRect, bodyRect);

    final clipPath = _getClip(calcDirection, arrowRect, bodyRect);
    context.pushTransform(needsCompositing, offset, transform,
        (context, offset) {
      context.pushClipPath(needsCompositing, offset, offset & size, clipPath,
          (context, offset) {
        final Paint backgroundPaint = Paint();
        backgroundPaint.color = color;
        context.canvas.drawRRect(
            RRect.fromRectXY(offset & size, borderRadius, borderRadius),
            backgroundPaint);
        super.paint(context, offset);
      });
    });
    // context.pushClipPath(needsCompositing, offset, offset & size, clipPath,
    //     (context, offset) {
    //   context.pushTransform(needsCompositing, offset, transform,
    //       (context, offset) {
    //     final Paint backgroundPaint = Paint();
    //     backgroundPaint.color = color;
    //     context.canvas.drawRRect(
    //         RRect.fromRectXY(offset & size, borderRadius, borderRadius),
    //         backgroundPaint);
    //     super.paint(context, offset);
    //   });
    // });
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
    final Path path = Path();
    final Path path2 = Path();
    path.addRRect(RRect.fromRectXY(bodyRect, borderRadius, borderRadius));
    if (direction == DSPopoverDirection.top) {
      path2
        ..moveTo(arrowRect.left, arrowRect.top)
        ..lineTo(arrowRect.left + arrowRect.width / 2, arrowRect.bottom)
        ..lineTo(arrowRect.right, arrowRect.top);
    } else if (direction == DSPopoverDirection.right) {
      path2
        ..moveTo(arrowRect.right, arrowRect.top)
        ..lineTo(arrowRect.left, arrowRect.top + arrowRect.height / 2)
        ..lineTo(arrowRect.right, arrowRect.bottom);
    } else if (direction == DSPopoverDirection.left) {
      path2
        ..moveTo(arrowRect.left, arrowRect.top)
        ..lineTo(arrowRect.right, arrowRect.top + arrowRect.height / 2)
        ..lineTo(arrowRect.left, arrowRect.bottom);
    } else {
      path2
        ..moveTo(arrowRect.left, arrowRect.bottom)
        ..lineTo(arrowRect.left + arrowRect.width / 2, arrowRect.top)
        ..lineTo(arrowRect.right, arrowRect.bottom);
    }
    path2.close();
    return Path.combine(PathOperation.union, path, path2);
  }
}

/// 判断位置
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
          : DSPopoverDirection.top;
    case DSPopoverDirection.bottom:
      return mediaSize.height > attachRect.bottom + size.height + arrowHeight
          ? DSPopoverDirection.bottom
          : DSPopoverDirection.top;
    case DSPopoverDirection.left:
      return (attachRect.left < size.width + arrowHeight)
          ? DSPopoverDirection.right
          : DSPopoverDirection.left;
    case DSPopoverDirection.right:
      return mediaSize.width > attachRect.right + size.width + arrowHeight
          ? DSPopoverDirection.right
          : DSPopoverDirection.left;
  }
}

/// 作用域
class DSPopoverScope extends InheritedWidget {
  /// 构造
  const DSPopoverScope({
    Key? key,
    required this.cancel,
    required Widget child,
  }) : super(key: key, child: child);

  /// 取消函数
  final DSOverlayFutureFunc cancel;

  /// 上下文
  static DSPopoverScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<DSPopoverScope>();
    if (scope == null) {
      throw 'PopoverAction must be a child widget of Popover';
    }
    return scope;
  }

  @override
  bool updateShouldNotify(DSPopoverScope oldWidget) {
    return cancel != oldWidget.cancel;
  }
}
