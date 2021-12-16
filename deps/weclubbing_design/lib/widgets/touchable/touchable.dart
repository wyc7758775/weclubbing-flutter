import 'dart:math';
import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../color_scheme/color_scheme.dart';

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
    /// 主色
    Color? primaryColor,

    /// 悬停色
    Color? hoverColor,

    /// 焦点色
    Color? focusColor,

    /// 高亮色
    Color? highlightColor,

    /// 禁用色
    Color? disabledColor,

    /// 背景色
    Color? backgroundColor,

    /// 阴影色
    Color? shadowColor,

    /// 阴影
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
    final MaterialStateProperty<Color?>? foregroundColor =
        (disabledColor == null && primaryColor == null)
            ? null
            : _DSTouchableDefaultForeground(primaryColor, disabledColor);
    final MaterialStateProperty<Color?>? overlayColor = (primaryColor == null)
        ? null
        : _DSTouchableDefaultOverlay(
            primaryColor, hoverColor, focusColor, highlightColor);
    final MaterialStateProperty<MouseCursor>? mouseCursor =
        (enabledMouseCursor == null && disabledMouseCursor == null)
            ? null
            : _DSTouchableDefaultMouseCursor(
                enabledMouseCursor!, disabledMouseCursor!);
    return ButtonStyle(
      textStyle: ButtonStyleButton.allOrNull<TextStyle>(textStyle),
      backgroundColor: ButtonStyleButton.allOrNull<Color>(backgroundColor),
      foregroundColor: foregroundColor,
      overlayColor: overlayColor,
      shadowColor: ButtonStyleButton.allOrNull<Color>(shadowColor),
      elevation: ButtonStyleButton.allOrNull<double>(elevation),
      padding: ButtonStyleButton.allOrNull<EdgeInsetsGeometry>(padding),
      minimumSize: ButtonStyleButton.allOrNull<Size>(minimumSize),
      fixedSize: ButtonStyleButton.allOrNull<Size>(fixedSize),
      maximumSize: ButtonStyleButton.allOrNull<Size>(maximumSize),
      side: ButtonStyleButton.allOrNull<BorderSide>(side),
      shape: ButtonStyleButton.allOrNull<OutlinedBorder>(shape),
      mouseCursor: mouseCursor,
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
    final DSThemeData themeData = DSTheme.of(context);
    final DSColorSchemeData colorSchemeData = themeData.colorSchemeData;
    final EdgeInsetsGeometry scaledPadding = ButtonStyleButton.scaledPadding(
      const EdgeInsets.all(0),
      const EdgeInsets.symmetric(),
      const EdgeInsets.symmetric(),
      MediaQuery.maybeOf(context)?.textScaleFactor ?? 1,
    );
    return styleFrom(
      primaryColor: colorSchemeData.primary,
      disabledColor: colorSchemeData.secondary,
      backgroundColor: Colors.transparent,
      highlightColor: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      textStyle: themeData.textThemeData.body,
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

/// 默认前景色
@immutable
class _DSTouchableDefaultForeground extends MaterialStateProperty<Color?> {
  _DSTouchableDefaultForeground(
    this.primaryColor,
    this.disabledColor,
  );

  final Color? primaryColor;
  final Color? disabledColor;

  @override
  Color? resolve(Set<MaterialState> states) {
    if (states.contains(MaterialState.disabled)) {
      return disabledColor;
    }
    return primaryColor;
  }

  @override
  String toString() {
    return '{disabled: $disabledColor, otherwise: $primaryColor}';
  }
}

@immutable
class _DSTouchableDefaultOverlay extends MaterialStateProperty<Color?> {
  _DSTouchableDefaultOverlay(
    this.primaryColor,
    this.hoverColor,
    this.focusColor,
    this.highlightColor,
  );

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

@immutable
class _DSTouchableDefaultMouseCursor extends MaterialStateProperty<MouseCursor>
    with Diagnosticable {
  _DSTouchableDefaultMouseCursor(this.enabledCursor, this.disabledCursor);

  final MouseCursor enabledCursor;
  final MouseCursor disabledCursor;

  @override
  MouseCursor resolve(Set<MaterialState> states) {
    if (states.contains(MaterialState.disabled)) return disabledCursor;
    return enabledCursor;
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
