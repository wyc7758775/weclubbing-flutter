import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

/// 触摸点击组件
class DSTouchable extends StatelessWidget {
  /// 构造
  const DSTouchable({
    Key? key,

    /// Ink
    this.color,
    this.padding,
    this.decoration,
    this.width,
    this.height,

    /// InkWell
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.onTapDown,
    this.onTapCancel,
    this.onHighlightChanged,
    this.onHover,
    this.mouseCursor,
    this.focusColor,
    this.hoverColor,
    this.highlightColor,
    this.overlayColor,
    this.splashColor,
    this.splashFactory,
    this.radius,
    this.borderRadius,
    this.customBorder,
    this.enableFeedback = true,
    this.excludeFromSemantics = false,
    this.focusNode,
    this.canRequestFocus = true,
    this.onFocusChange,
    this.autofocus = false,
    required this.child,

    ///
    this.onPress,
    this.activeOpacity = 0.2,
    this.underlayColor = Colors.transparent,
    this.border,
  })  : assert(activeOpacity >= 0.0 && activeOpacity <= 1.0),
        super(key: key);

  /// Ink
  final Color? color;

  ///
  final EdgeInsetsGeometry? padding;

  ///
  final Decoration? decoration;

  ///
  final double? width;

  ///
  final double? height;

  /// InkWell
  final GestureTapCallback? onTap;

  ///
  final GestureTapCallback? onDoubleTap;

  ///
  final GestureLongPressCallback? onLongPress;

  ///
  final GestureTapDownCallback? onTapDown;

  ///
  final GestureTapCancelCallback? onTapCancel;

  ///
  final ValueChanged<bool>? onHighlightChanged;

  ///
  final ValueChanged<bool>? onHover;

  ///
  final MouseCursor? mouseCursor;

  ///
  final Color? focusColor;

  ///
  final Color? hoverColor;

  ///
  final Color? highlightColor;

  ///
  final MaterialStateProperty<Color?>? overlayColor;

  ///
  final Color? splashColor;

  ///
  final InteractiveInkFeatureFactory? splashFactory;

  ///
  final double? radius;

  ///
  final BorderRadius? borderRadius;

  ///
  final ShapeBorder? customBorder;

  ///
  final bool enableFeedback;

  ///
  final bool excludeFromSemantics;

  ///
  final FocusNode? focusNode;

  ///
  final bool canRequestFocus;

  ///
  final ValueChanged<bool>? onFocusChange;

  ///
  final bool autofocus;

  ///
  final Widget child;

  /// custom
  /// 点击

  final GestureTapCallback? onPress;

  /// 点击透明度
  final double activeOpacity;

  /// 点击背景
  final Color? underlayColor;

  /// 边框
  final BoxBorder? border;

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Ink(
      color: color,
      padding: padding,
      decoration: decoration,
      width: width,
      height: height,
      child: InkWell(
        onTap: onPress ?? onTap,
        onDoubleTap: onDoubleTap,
        onLongPress: onLongPress,
        onTapDown: onTapDown,
        onTapCancel: onTapCancel,
        onHighlightChanged: onHighlightChanged,
        onHover: onHover,
        mouseCursor: mouseCursor,
        focusColor: focusColor,
        hoverColor: hoverColor,
        highlightColor: highlightColor,
        overlayColor: overlayColor,
        splashColor: splashColor,
        splashFactory: splashFactory,
        radius: radius,
        borderRadius: borderRadius,
        customBorder: customBorder,
        enableFeedback: enableFeedback,
        excludeFromSemantics: excludeFromSemantics,
        focusNode: focusNode,
        canRequestFocus: canRequestFocus,
        onFocusChange: onFocusChange,
        autofocus: autofocus,
        child: child,
      ),
    );
  }
}
