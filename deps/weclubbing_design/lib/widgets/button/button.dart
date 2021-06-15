import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../loading/loading.dart';
import '../text/text.dart';
import '../touchable/touchable.dart';

part 'button_theme.dart';

/// 按钮类型
enum DSButtonType {
  /// 默认按钮
  normal,

  /// 主要按钮
  primary,
}

/// 按钮尺寸
enum DSButtonSize {
  /// 大尺寸
  large,

  /// 中尺寸
  medium,

  /// 小尺寸
  small,
}

/// 按钮
class DSButton extends StatelessWidget {
  /// 构造
  const DSButton({
    Key? key,
    this.type = DSButtonType.normal,
    this.size = DSButtonSize.medium,
    this.text,
    this.textWidget,
    this.icon,
    this.plain = false,
    this.round = true,
    this.disabled = false,
    this.hairline = false,
    this.loading = false,
    this.loadingText,
    this.loadingTextWidget,
    this.loadingType = DSLoadingType.circular,
    this.loadingSize,
    this.shadowColor = Colors.transparent,
    this.elevation = 0,
    this.shape,
    this.splashFactory = DSTouchableHighlight.splashFactory,
    this.padding,
    this.textStyle,
    this.mainAxisAlignment = MainAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.min,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.textDirection,
    this.verticalDirection = VerticalDirection.down,
    this.textBaseline,
    this.onPress,
    this.onLongPress,
    this.touchableThemeData,
    this.loadingThemeData,
  }) : super(key: key);

  /// 类型，可选值为 normal primary success warning danger
  final DSButtonType type;

  /// 尺寸，可选值为 mini small normal large
  final DSButtonSize size;

  /// 按钮文字
  final String? text;

  /// 按钮文字组件
  final Widget? textWidget;

  /// 左侧图标
  final Widget? icon;

  /// 是否为朴素按钮
  final bool plain;

  /// 是否为圆形按钮
  final bool round;

  /// 是否为禁用按钮
  final bool disabled;

  /// 细边框 0.5pt
  final bool hairline;

  /// 是否显示为加载状态
  final bool loading;

  /// 加载状态提示文字
  final String? loadingText;

  /// 加载状态提示文字组件
  final Widget? loadingTextWidget;

  /// 加载状态图标类型
  final DSLoadingType loadingType;

  /// 加载图标大小
  final double? loadingSize;

  /// 阴影颜色
  final Color shadowColor;

  /// 阴影
  final double elevation;

  /// 边框
  final OutlinedBorder? shape;

  /// 飞溅效果
  final InteractiveInkFeatureFactory? splashFactory;

  /// 内边距
  final EdgeInsetsGeometry? padding;

  /// 文本样式
  final TextStyle? textStyle;

  /// 主轴对齐
  final MainAxisAlignment mainAxisAlignment;

  /// 主轴尺寸
  final MainAxisSize mainAxisSize;

  /// 次轴对齐
  final CrossAxisAlignment crossAxisAlignment;

  /// 主轴方向
  final TextDirection? textDirection;

  /// 纵轴方向
  final VerticalDirection verticalDirection;

  /// 基线
  final TextBaseline? textBaseline;

  /// 点击后回调
  final VoidCallback? onPress;

  /// 长按后回调
  final VoidCallback? onLongPress;

  /// 触摸主题
  final DSTouchableThemeData? touchableThemeData;

  /// 加载主题
  final DSLoadingThemeData? loadingThemeData;

  /// 渲染
  @override
  Widget build(BuildContext context) {
    final enable = !disabled && !loading;
    final buttonThemeData = DSButtonTheme.of(context);
    final themeData = DSTheme.of(context);

    Color? primaryColor;
    Color? highlightColor;
    Color? backgroundColor;
    Color? disabledColor = buttonThemeData.buttonDisabledColor;
    Color? fontColor;
    double? fontSize;
    double? minHeight;
    double? paddingVertical;
    double? paddingHorizontal;
    BorderSide? borderSide;
    BorderRadiusGeometry? borderRadius;
    switch (type) {
      case DSButtonType.normal:
        primaryColor = buttonThemeData.buttonNormalTypeColor;
        highlightColor = buttonThemeData.buttonNormalTypeHighlightColor;
        backgroundColor = buttonThemeData.buttonNormalTypeBackgroundColor;
        fontColor = buttonThemeData.buttonNormalTypeColor;
        break;
      case DSButtonType.primary:
        primaryColor = buttonThemeData.buttonPrimaryTypeColor;
        highlightColor = buttonThemeData.buttonPrimaryTypeHighlightColor;
        backgroundColor = buttonThemeData.buttonPrimaryTypeBackgroundColor;
        fontColor = buttonThemeData.buttonPrimaryTypeColor;
        break;
    }
    switch (size) {
      case DSButtonSize.large:
        fontSize = buttonThemeData.buttonLargeSizeFontSize;
        minHeight = buttonThemeData.buttonLargeSizeHeight;
        paddingVertical = buttonThemeData.buttonLargeSizePaddingVertical;
        paddingHorizontal = buttonThemeData.buttonLargeSizePaddingHorizontal;
        break;
      case DSButtonSize.medium:
        fontSize = buttonThemeData.buttonMediumSizeFontSize;
        minHeight = buttonThemeData.buttonMediumSizeHeight;
        paddingVertical = buttonThemeData.buttonMediumSizePaddingVertical;
        paddingHorizontal = buttonThemeData.buttonMediumSizePaddingHorizontal;
        break;
      case DSButtonSize.small:
        fontSize = buttonThemeData.buttonSmallSizeFontSize;
        minHeight = buttonThemeData.buttonSmallSizeHeight;
        paddingVertical = buttonThemeData.buttonSmallSizePaddingVertical;
        paddingHorizontal = buttonThemeData.buttonSmallSizePaddingHorizontal;
        break;
    }

    if (round) {
      borderRadius = const BorderRadius.all(Radius.circular(999));
    }

    if (plain) {
      borderSide = backgroundColor != null
          ? BorderSide(
              color: backgroundColor,
              width: hairline ? 0.5 : 1,
            )
          : BorderSide.none;
      primaryColor = buttonThemeData.buttonPlainColor;
      fontColor = buttonThemeData.buttonPlainColor;
      // highlightColor = buttonThemeData.buttonPlainBackgroundColor;
      backgroundColor = buttonThemeData.buttonPlainBackgroundColor;
    }

    if (!enable) {
      disabledColor = buttonThemeData.buttonDisabledColor;
      fontColor = buttonThemeData.buttonDisabledColor;
      backgroundColor = buttonThemeData.buttonDisabledBackgroundColor;
    }

    final scaledPadding = padding ??
        ButtonStyleButton.scaledPadding(
          EdgeInsets.symmetric(
              vertical: paddingVertical ?? 0,
              horizontal: paddingHorizontal ?? 0),
          const EdgeInsets.symmetric(),
          const EdgeInsets.symmetric(),
          MediaQuery.maybeOf(context)?.textScaleFactor ?? 1,
        );
    final _textStyle = (themeData.textThemeData.body ?? const TextStyle())
        .copyWith(color: fontColor, fontSize: fontSize)
        .merge(textStyle);
    final buttonStyle = DSTouchable.styleFrom(
      primaryColor: primaryColor,
      hoverColor: highlightColor,
      focusColor: highlightColor,
      highlightColor: highlightColor,
      disabledColor: disabledColor,
      backgroundColor: backgroundColor,
      shadowColor: shadowColor,
      elevation: elevation,
      textStyle: _textStyle,
      padding: scaledPadding,
      minimumSize: Size(0, minHeight ?? 0),
      shape: shape ??
          RoundedRectangleBorder(
              side: borderSide ?? BorderSide.none,
              borderRadius: borderRadius ?? BorderRadius.zero),
      enabledMouseCursor: SystemMouseCursors.click,
      disabledMouseCursor: SystemMouseCursors.forbidden,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      tapTargetSize: MaterialTapTargetSize.padded,
      animationDuration: DSThemeAnimationDuration,
      enableFeedback: true,
      alignment: Alignment.center,
      splashFactory: splashFactory,
    );
    final _touchableThemeData =
        DSTouchableThemeData(style: buttonStyle).merge(touchableThemeData);
    final _loadingThemeData = DSLoadingThemeData(
      loadingTextColor: fontColor,
      loadingTextFontSize: fontSize,
      loadingColor: fontColor,
      loadingSize: fontSize,
      loadingSpacer: buttonThemeData.buttonLoadingSpacer,
      loadingCircularBackgroundColor: backgroundColor,
    ).merge(loadingThemeData);

    return DSTouchableTheme(
      data: _touchableThemeData,
      child: DSTouchable(
        onPress: enable ? onPress : null,
        onLongPress: enable ? onLongPress : null,
        child: Row(
          mainAxisAlignment: mainAxisAlignment,
          mainAxisSize: mainAxisSize,
          crossAxisAlignment: crossAxisAlignment,
          textDirection: textDirection,
          verticalDirection: verticalDirection,
          textBaseline: textBaseline,
          children: [
            if (loading)
              DSLoadingTheme(
                data: _loadingThemeData,
                child: DSLoading(
                    type: loadingType,
                    text: loadingText,
                    textWidget: loadingTextWidget),
              )
            else
              DSText(data: text, style: _textStyle),
          ],
        ),
      ),
    );
  }
}
