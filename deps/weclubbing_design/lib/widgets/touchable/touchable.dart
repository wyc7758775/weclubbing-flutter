import 'package:flutter/material.dart';

import '../../helpers/helpers.dart';

part 'touchable_theme.dart';

/// 触摸点击组件
class DSTouchable extends StatelessWidget
    with ExtendThemeMixin<DSTouchableTheme> {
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

    /// custom
    this.onPress,
    this.theme,
  }) : super(key: key);

  /// Ink
  /// 背景颜色
  final Color? color;

  /// 内边距
  final EdgeInsetsGeometry? padding;

  /// 装饰
  final Decoration? decoration;

  /// 宽度
  final double? width;

  /// 高度
  final double? height;

  /// InkWell
  /// 点击
  final GestureTapCallback? onTap;

  /// 双击
  final GestureTapCallback? onDoubleTap;

  /// 长按
  final GestureLongPressCallback? onLongPress;

  /// 点击抬起
  final GestureTapDownCallback? onTapDown;

  /// 点击取消
  final GestureTapCancelCallback? onTapCancel;

  /// 高亮回调
  final ValueChanged<bool>? onHighlightChanged;

  /// web 悬停回调
  final ValueChanged<bool>? onHover;

  /// web 鼠标
  final MouseCursor? mouseCursor;

  /// web 焦点颜色
  final Color? focusColor;

  /// web 悬停颜色
  final Color? hoverColor;

  /// 高亮颜色
  final Color? highlightColor;

  /// 覆盖物颜色
  final MaterialStateProperty<Color?>? overlayColor;

  /// 涟漪颜色
  final Color? splashColor;

  ///
  final InteractiveInkFeatureFactory? splashFactory;

  /// 圆角
  final double? radius;

  /// 边框圆角
  final BorderRadius? borderRadius;

  /// 自定义边框
  final ShapeBorder? customBorder;

  /// 是否回退
  final bool enableFeedback;

  ///
  final bool excludeFromSemantics;

  /// 焦点节点
  final FocusNode? focusNode;

  /// 是否允许请求焦点
  final bool canRequestFocus;

  /// 焦点回调
  final ValueChanged<bool>? onFocusChange;

  /// 自动焦点
  final bool autofocus;

  /// 子元素
  final Widget child;

  /// custom
  /// 点击
  final GestureTapCallback? onPress;

  /// 自定义主题
  final DSTouchableTheme? theme;

  /// 合并主题
  DSTouchableTheme get _theme => componentTheme.merge(theme);

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Ink(
      color: color ?? _theme.color,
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
        focusColor: focusColor ?? _theme.focusColor,
        hoverColor: hoverColor ?? _theme.hoverColor,
        highlightColor: highlightColor ?? _theme.highlightColor,
        overlayColor: overlayColor,
        splashColor: splashColor ?? _theme.splashColor,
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
