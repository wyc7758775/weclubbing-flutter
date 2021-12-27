import 'dart:math';
import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import '../../theme/theme.dart';

part 'touchable_highlight.dart';
part 'touchable_theme.dart';

///
class DSTouchable extends ButtonStyleButton {
  /// 构造
  const DSTouchable({
    Key? key,

    /// 点击
    VoidCallback? onPress,

    /// 长按
    VoidCallback? onLongPress,

    /// 悬停
    ValueChanged<bool>? onHover,

    /// 焦点改变
    ValueChanged<bool>? onFocusChange,

    /// 样式
    ButtonStyle? style,

    /// 焦点
    FocusNode? focusNode,

    /// 自动触发焦点
    bool autofocus = false,

    /// 裁剪
    Clip clipBehavior = Clip.none,

    /// 子组件
    required Widget child,
  }) : super(
          key: key,
          onPressed: onPress,
          onLongPress: onLongPress,
          onHover: onHover,
          onFocusChange: onFocusChange,
          style: style,
          focusNode: focusNode,
          autofocus: autofocus,
          clipBehavior: clipBehavior,
          child: child,
        );

  /// 图标
  factory DSTouchable.icon({
    Key? key,
    required VoidCallback? onPress,
    VoidCallback? onLongPress,
    ButtonStyle? style,
    FocusNode? focusNode,
    bool? autofocus,
    Clip? clipBehavior,
    required Widget icon,
    required Widget label,
  }) = _DSTouchableWithIcon;

  /// 拷贝样式
  static ButtonStyle styleFrom({
    /// 背景主色
    Color? primaryColor,

    /// 背景悬停色
    Color? hoverColor,

    /// 背景焦点色
    Color? focusColor,

    /// 背景高亮色
    Color? highlightColor,

    /// 前景高亮色
    Color? foregroundHighlightColor,

    /// 背景禁用色
    Color? disabledColor,

    /// 背景色
    Color? backgroundColor,

    /// 背景阴影色
    Color? shadowColor,

    /// 背景阴影
    double? elevation,

    /// 文本样式
    TextStyle? textStyle,

    /// 内边距
    EdgeInsetsGeometry? padding,

    /// 最小尺寸
    Size? minimumSize,

    /// 固定尺寸
    Size? fixedSize,

    /// 最大尺寸
    Size? maximumSize,

    /// 边框
    BorderSide? side,

    /// 边框
    OutlinedBorder? shape,

    /// 是否启用鼠标光标
    MouseCursor? enabledMouseCursor,

    /// 是否禁用鼠标光标
    MouseCursor? disabledMouseCursor,

    /// 视觉密度
    VisualDensity? visualDensity,

    /// 点击目标尺寸
    MaterialTapTargetSize? tapTargetSize,

    /// 动画持续时间
    Duration? animationDuration,

    /// 启用反馈
    bool? enableFeedback,

    /// 对齐
    AlignmentGeometry? alignment,

    /// 飞溅效果
    InteractiveInkFeatureFactory? splashFactory,
  }) {
    final MaterialStateProperty<Color?>? _foregroundColor =
        _DSTouchableDefaultForeground(
      primaryColor: primaryColor,
      highlightColor: foregroundHighlightColor,
      disabledColor: disabledColor,
    );
    final MaterialStateProperty<Color?>? _overlayColor =
        _DSTouchableDefaultOverlay(
      primaryColor: primaryColor,
      hoverColor: hoverColor,
      focusColor: focusColor,
      highlightColor: highlightColor,
    );
    final MaterialStateProperty<MouseCursor>? _mouseCursor =
        (enabledMouseCursor == null && disabledMouseCursor == null)
            ? null
            : _DSTouchableDefaultMouseCursor(
                enabledCursor: enabledMouseCursor!,
                disabledCursor: disabledMouseCursor!,
              );
    final MaterialStateProperty<BorderSide?>? _side = side == null
        ? null
        : _DSTouchableDefaultSide(
            side: side,
            highlightColor: highlightColor,
            disabledColor: disabledColor,
          );
    final MaterialStateProperty<OutlinedBorder?>? _shape = shape == null
        ? null
        : _DSTouchableDefaultShape(
            shape: shape,
            highlightColor: highlightColor,
            disabledColor: disabledColor,
          );
    return ButtonStyle(
      foregroundColor: _foregroundColor,
      overlayColor: _overlayColor,
      mouseCursor: _mouseCursor,
      side: _side,
      shape: _shape,
      textStyle: ButtonStyleButton.allOrNull<TextStyle>(textStyle),
      backgroundColor: ButtonStyleButton.allOrNull<Color>(backgroundColor),
      shadowColor: ButtonStyleButton.allOrNull<Color>(shadowColor),
      elevation: ButtonStyleButton.allOrNull<double>(elevation),
      padding: ButtonStyleButton.allOrNull<EdgeInsetsGeometry>(padding),
      minimumSize: ButtonStyleButton.allOrNull<Size>(minimumSize),
      fixedSize: ButtonStyleButton.allOrNull<Size>(fixedSize),
      maximumSize: ButtonStyleButton.allOrNull<Size>(maximumSize),
      visualDensity: visualDensity,
      tapTargetSize: tapTargetSize,
      animationDuration: animationDuration,
      enableFeedback: enableFeedback,
      alignment: alignment,
      splashFactory: splashFactory,
    );
  }

  /// 上下文默认样式
  @override
  ButtonStyle defaultStyleOf(BuildContext context) {
    final EdgeInsetsGeometry scaledPadding = ButtonStyleButton.scaledPadding(
      const EdgeInsets.all(0),
      const EdgeInsets.symmetric(),
      const EdgeInsets.symmetric(),
      MediaQuery.maybeOf(context)?.textScaleFactor ?? 1,
    );
    return styleFrom(
      primaryColor: context.color_grey1,
      disabledColor: context.color_grey1,
      backgroundColor: Colors.transparent,
      highlightColor: Colors.transparent,
      foregroundHighlightColor: context.color_grey1,
      shadowColor: Colors.transparent,
      elevation: 0,
      textStyle: context.t16,
      padding: scaledPadding,
      minimumSize: const Size(0, 0),
      maximumSize: Size.infinite,
      shape: const RoundedRectangleBorder(),
      enabledMouseCursor: SystemMouseCursors.click,
      disabledMouseCursor: SystemMouseCursors.forbidden,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      animationDuration: DSThemeAnimationDuration,
      enableFeedback: true,
      alignment: Alignment.center,
      splashFactory: DSTouchableHighlight.splashFactory,
    );
  }

  /// 上下文样式
  @override
  ButtonStyle? themeStyleOf(BuildContext context) {
    return DSTouchableTheme.of(context).style;
  }
}

/// 默认前景
@immutable
class _DSTouchableDefaultForeground extends MaterialStateProperty<Color?> {
  _DSTouchableDefaultForeground({
    this.primaryColor,
    this.highlightColor,
    this.disabledColor,
  });

  /// 主色
  final Color? primaryColor;

  /// 高亮色
  final Color? highlightColor;

  /// 禁用色
  final Color? disabledColor;

  @override
  Color? resolve(Set<MaterialState> states) {
    if (states.contains(MaterialState.disabled)) {
      return disabledColor;
    }
    if (states.contains(MaterialState.hovered) ||
        states.contains(MaterialState.focused) ||
        states.contains(MaterialState.pressed) ||
        states.contains(MaterialState.dragged) ||
        states.contains(MaterialState.selected)) {
      return highlightColor;
    }
    return primaryColor;
  }

  @override
  String toString() {
    return '{disabled: $disabledColor, highlightColor: $highlightColor otherwise: $primaryColor}';
  }
}

/// 默认遮罩
@immutable
class _DSTouchableDefaultOverlay extends MaterialStateProperty<Color?> {
  _DSTouchableDefaultOverlay({
    this.primaryColor,
    this.hoverColor,
    this.focusColor,
    this.highlightColor,
  });

  final Color? primaryColor;
  final Color? hoverColor;
  final Color? focusColor;
  final Color? highlightColor;

  @override
  Color? resolve(Set<MaterialState> states) {
    if (states.contains(MaterialState.hovered)) {
      return hoverColor;
    }
    if (states.contains(MaterialState.focused)) {
      return focusColor;
    }
    if (states.contains(MaterialState.pressed)) {
      return highlightColor;
    }
    return primaryColor;
  }

  @override
  String toString() {
    return '{hovered: $hoverColor, focused: $focusColor, pressed: $highlightColor, otherwise: $primaryColor}';
  }
}

/// 默认游标
@immutable
class _DSTouchableDefaultMouseCursor extends MaterialStateProperty<MouseCursor>
    with Diagnosticable {
  _DSTouchableDefaultMouseCursor({
    required this.enabledCursor,
    required this.disabledCursor,
  });

  final MouseCursor enabledCursor;
  final MouseCursor disabledCursor;

  @override
  MouseCursor resolve(Set<MaterialState> states) {
    if (states.contains(MaterialState.disabled)) return disabledCursor;
    return enabledCursor;
  }
}

/// 默认边框
@immutable
class _DSTouchableDefaultSide extends MaterialStateProperty<BorderSide?> {
  _DSTouchableDefaultSide({
    required this.side,
    this.highlightColor,
    this.disabledColor,
  });

  /// 形状
  final BorderSide side;

  /// 高亮色
  final Color? highlightColor;

  /// 禁用色
  final Color? disabledColor;

  @override
  BorderSide? resolve(Set<MaterialState> states) {
    if (states.contains(MaterialState.disabled)) {
      return side.copyWith(color: disabledColor);
    }
    if (states.contains(MaterialState.hovered) ||
        states.contains(MaterialState.focused) ||
        states.contains(MaterialState.pressed) ||
        states.contains(MaterialState.dragged) ||
        states.contains(MaterialState.selected)) {
      return side.copyWith(color: highlightColor);
    }
    return side;
  }

  @override
  String toString() {
    return '{disabled: $disabledColor, highlightColor: $highlightColor';
  }
}

/// 默认形状
@immutable
class _DSTouchableDefaultShape extends MaterialStateProperty<OutlinedBorder?> {
  _DSTouchableDefaultShape({
    required this.shape,
    this.highlightColor,
    this.disabledColor,
  });

  /// 形状
  final OutlinedBorder shape;

  /// 高亮色
  final Color? highlightColor;

  /// 禁用色
  final Color? disabledColor;

  @override
  OutlinedBorder? resolve(Set<MaterialState> states) {
    final _side = shape.side;
    if (states.contains(MaterialState.disabled)) {
      return shape.copyWith(side: _side.copyWith(color: disabledColor));
    }
    if (states.contains(MaterialState.hovered) ||
        states.contains(MaterialState.focused) ||
        states.contains(MaterialState.pressed) ||
        states.contains(MaterialState.dragged) ||
        states.contains(MaterialState.selected)) {
      return shape.copyWith(side: _side.copyWith(color: highlightColor));
    }
    return shape;
  }

  @override
  String toString() {
    return '{disabled: $disabledColor, highlightColor: $highlightColor';
  }
}

class _DSTouchableWithIcon extends DSTouchable {
  _DSTouchableWithIcon({
    Key? key,
    required VoidCallback? onPress,
    VoidCallback? onLongPress,
    ButtonStyle? style,
    FocusNode? focusNode,
    bool? autofocus,
    Clip? clipBehavior,
    required Widget icon,
    required Widget label,
  }) : super(
          key: key,
          onPress: onPress,
          onLongPress: onLongPress,
          style: style,
          focusNode: focusNode,
          autofocus: autofocus ?? false,
          clipBehavior: clipBehavior ?? Clip.none,
          child: _DSTouchableWithIconChild(icon: icon, label: label),
        );

  @override
  ButtonStyle defaultStyleOf(BuildContext context) {
    final EdgeInsetsGeometry scaledPadding = ButtonStyleButton.scaledPadding(
      const EdgeInsets.all(8),
      const EdgeInsets.symmetric(horizontal: 4),
      const EdgeInsets.symmetric(horizontal: 4),
      MediaQuery.maybeOf(context)?.textScaleFactor ?? 1,
    );
    return super.defaultStyleOf(context).copyWith(
          padding: MaterialStateProperty.all<EdgeInsetsGeometry>(scaledPadding),
        );
  }
}

class _DSTouchableWithIconChild extends StatelessWidget {
  const _DSTouchableWithIconChild({
    Key? key,
    required this.label,
    required this.icon,
  }) : super(key: key);

  final Widget label;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    final double scale = MediaQuery.maybeOf(context)?.textScaleFactor ?? 1;
    final double gap = scale <= 1 ? 8 : lerpDouble(8, 4, min(scale - 1, 1))!;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[icon, SizedBox(width: gap), label],
    );
  }
}
